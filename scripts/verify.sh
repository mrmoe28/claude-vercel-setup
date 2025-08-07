#!/bin/bash

# 🔍 Verification Script - Check if everything is working
# This script helps diagnose installation issues

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Emojis
CHECK="✅"
CROSS="❌"
WARNING="⚠️"
INFO="ℹ️"
SEARCH="🔍"

echo -e "${BLUE}${SEARCH} Claude + Vercel Setup Verification${NC}"
echo -e "${CYAN}This script will check if everything is installed and working correctly.${NC}"
echo ""

# Track results
ISSUES_FOUND=0

print_header() {
    echo -e "${BLUE}== $1 ==${NC}"
}

print_success() {
    echo -e "${GREEN}${CHECK} $1${NC}"
}

print_error() {
    echo -e "${RED}${CROSS} $1${NC}"
    ((ISSUES_FOUND++))
}

print_warning() {
    echo -e "${YELLOW}${WARNING} $1${NC}"
}

print_info() {
    echo -e "${CYAN}${INFO} $1${NC}"
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check system info
check_system() {
    print_header "System Information"
    
    # OS
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        print_success "Operating System: Linux"
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        print_success "Operating System: macOS"
    else
        print_warning "Operating System: $OSTYPE (may have limited support)"
    fi
    
    # Architecture
    ARCH=$(uname -m)
    print_info "Architecture: $ARCH"
    
    # Shell
    print_info "Shell: $SHELL"
    
    echo ""
}

# Check Node.js ecosystem
check_nodejs() {
    print_header "Node.js Ecosystem"
    
    # Node.js
    if command_exists node; then
        NODE_VERSION=$(node --version)
        NODE_MAJOR=$(echo $NODE_VERSION | sed 's/v//' | cut -d. -f1)
        
        if [ "$NODE_MAJOR" -ge 14 ]; then
            print_success "Node.js: $NODE_VERSION (supported)"
        else
            print_error "Node.js: $NODE_VERSION (version 14+ required)"
            print_info "Update at: https://nodejs.org"
        fi
    else
        print_error "Node.js: Not installed"
        print_info "Install from: https://nodejs.org"
    fi
    
    # npm
    if command_exists npm; then
        NPM_VERSION=$(npm --version)
        print_success "npm: v$NPM_VERSION"
        
        # Check npm config
        NPM_PREFIX=$(npm config get prefix 2>/dev/null || echo "unknown")
        print_info "npm prefix: $NPM_PREFIX"
    else
        print_error "npm: Not installed"
    fi
    
    # npx
    if command_exists npx; then
        print_success "npx: Available"
    else
        print_error "npx: Not available"
        print_info "Usually comes with npm, try reinstalling Node.js"
    fi
    
    echo ""
}

# Check Claude CLI
check_claude() {
    print_header "Claude CLI"
    
    if command_exists claude; then
        # Get version
        if CLAUDE_VERSION=$(claude --version 2>/dev/null); then
            print_success "Claude CLI: $CLAUDE_VERSION"
            
            # Test basic functionality
            print_info "Testing Claude CLI..."
            if timeout 10 claude "What is 2+2?" >/dev/null 2>&1; then
                print_success "Claude CLI: Responds to queries"
            else
                print_warning "Claude CLI: Installed but may have issues responding"
                print_info "Try: claude --help"
            fi
        else
            print_error "Claude CLI: Installed but not working properly"
        fi
        
        # Check installation path
        CLAUDE_PATH=$(which claude)
        print_info "Claude CLI location: $CLAUDE_PATH"
    else
        print_error "Claude CLI: Not installed"
        print_info "Install with: npm install -g @anthropic-ai/claude-code"
    fi
    
    echo ""
}

# Check Vercel CLI
check_vercel() {
    print_header "Vercel CLI"
    
    if command_exists vercel; then
        VERCEL_VERSION=$(vercel --version 2>/dev/null || echo "unknown")
        print_success "Vercel CLI: $VERCEL_VERSION"
        
        # Check if logged in
        if vercel whoami >/dev/null 2>&1; then
            VERCEL_USER=$(vercel whoami 2>/dev/null)
            print_success "Vercel: Logged in as $VERCEL_USER"
        else
            print_warning "Vercel: Not logged in"
            print_info "Login with: vercel login"
        fi
        
        # Check installation path
        VERCEL_PATH=$(which vercel)
        print_info "Vercel CLI location: $VERCEL_PATH"
    else
        print_error "Vercel CLI: Not installed"
        print_info "Install with: npm install -g vercel"
    fi
    
    echo ""
}

# Check MCP Setup
check_mcp() {
    print_header "MCP Integration"
    
    MCP_DIR="$HOME/.claude-vercel-mcp"
    CLAUDE_CONFIG="$HOME/.config/claude/claude_desktop_config.json"
    
    # Check MCP directory
    if [ -d "$MCP_DIR" ]; then
        print_success "MCP server directory: Exists"
        
        # Check package.json
        if [ -f "$MCP_DIR/package.json" ]; then
            print_success "MCP server: package.json found"
        else
            print_error "MCP server: package.json missing"
        fi
        
        # Check node_modules
        if [ -d "$MCP_DIR/node_modules" ]; then
            print_success "MCP server: Dependencies installed"
        else
            print_warning "MCP server: Dependencies not installed"
            print_info "Run: cd $MCP_DIR && npm install"
        fi
        
        # Check .env file
        if [ -f "$MCP_DIR/.env" ]; then
            print_success "MCP server: Environment file exists"
            
            # Check for token (without revealing it)
            if grep -q "VERCEL_TOKEN=" "$MCP_DIR/.env" && ! grep -q "VERCEL_TOKEN=your_" "$MCP_DIR/.env"; then
                print_success "MCP server: Vercel token configured"
            else
                print_warning "MCP server: Vercel token not configured"
                print_info "Add your token to: $MCP_DIR/.env"
            fi
        else
            print_warning "MCP server: Environment file missing"
            print_info "Create: $MCP_DIR/.env"
        fi
    else
        print_error "MCP server directory: Not found"
        print_info "Run the setup tool to create it"
    fi
    
    # Check Claude Desktop config
    if [ -f "$CLAUDE_CONFIG" ]; then
        print_success "Claude Desktop: Config file exists"
        
        # Check for MCP configuration
        if grep -q "vercel-mcp" "$CLAUDE_CONFIG" 2>/dev/null; then
            print_success "Claude Desktop: Vercel MCP configured"
        else
            print_warning "Claude Desktop: Vercel MCP not configured"
            print_info "Run the setup tool to configure it"
        fi
    else
        print_warning "Claude Desktop: Config file not found"
        print_info "This is normal if you haven't used Claude Desktop yet"
    fi
    
    echo ""
}

# Check file permissions
check_permissions() {
    print_header "Permissions & Access"
    
    # Check npm global directory
    if command_exists npm; then
        NPM_PREFIX=$(npm config get prefix 2>/dev/null)
        if [ -w "$NPM_PREFIX" ] || [ -w "$NPM_PREFIX/lib/node_modules" ]; then
            print_success "npm: Can install global packages"
        else
            print_warning "npm: May need permission fixes for global installs"
            print_info "Fix with: sudo chown -R \$(whoami) \$(npm config get prefix)/{lib/node_modules,bin,share}"
        fi
    fi
    
    # Check home directory access
    if [ -w "$HOME" ]; then
        print_success "Home directory: Writable"
    else
        print_error "Home directory: Not writable"
    fi
    
    echo ""
}

# Test network connectivity
check_network() {
    print_header "Network Connectivity"
    
    # Test npm registry
    if timeout 5 curl -s https://registry.npmjs.org >/dev/null 2>&1; then
        print_success "npm registry: Accessible"
    else
        print_warning "npm registry: Connection issues"
        print_info "Check your internet connection"
    fi
    
    # Test GitHub
    if timeout 5 curl -s https://github.com >/dev/null 2>&1; then
        print_success "GitHub: Accessible"
    else
        print_warning "GitHub: Connection issues"
    fi
    
    # Test Vercel
    if timeout 5 curl -s https://vercel.com >/dev/null 2>&1; then
        print_success "Vercel: Accessible"
    else
        print_warning "Vercel: Connection issues"
    fi
    
    echo ""
}

# Generate report
generate_report() {
    print_header "Verification Summary"
    
    if [ $ISSUES_FOUND -eq 0 ]; then
        print_success "No issues found! Your setup looks good."
        echo ""
        print_info "You can now:"
        echo "  • Use Claude CLI: claude \"your question\""
        echo "  • Use Vercel CLI: vercel --help"
        echo "  • Use Claude Desktop with Vercel integration"
    elif [ $ISSUES_FOUND -eq 1 ]; then
        print_warning "1 issue found. See details above."
    else
        print_warning "$ISSUES_FOUND issues found. See details above."
    fi
    
    echo ""
    print_info "Need help? Check our guides:"
    echo "  • FAQ: https://github.com/ekodevapps/create-claude-vercel-setup/blob/main/docs/FAQ.md"
    echo "  • Troubleshooting: https://github.com/ekodevapps/create-claude-vercel-setup/blob/main/TROUBLESHOOTING.md"
    echo "  • GitHub Issues: https://github.com/ekodevapps/create-claude-vercel-setup/issues"
    echo ""
}

# Main execution
main() {
    check_system
    check_nodejs
    check_claude
    check_vercel
    check_mcp
    check_permissions
    check_network
    generate_report
}

# Run main function
main "$@"