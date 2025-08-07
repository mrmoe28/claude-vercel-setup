#!/bin/bash

# 🚀 Create Claude Vercel Setup - One-Click Installer
# Easy installation script for beginners

set -e  # Exit on any error

# Colors for pretty output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Emojis for fun
ROCKET="🚀"
CHECK="✅"
CROSS="❌"
WARNING="⚠️"
THINKING="🤔"
PARTY="🎉"

echo -e "${BLUE}${ROCKET} Welcome to Claude + Vercel Setup!${NC}"
echo -e "${CYAN}This script will help you set up Claude CLI with Vercel integration.${NC}"
echo ""

# Function to print colored output
print_step() {
    echo -e "${BLUE}${1}${NC}"
}

print_success() {
    echo -e "${GREEN}${CHECK} ${1}${NC}"
}

print_error() {
    echo -e "${RED}${CROSS} ${1}${NC}"
}

print_warning() {
    echo -e "${YELLOW}${WARNING} ${1}${NC}"
}

print_info() {
    echo -e "${CYAN}${THINKING} ${1}${NC}"
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to check system requirements
check_system() {
    print_step "Checking system requirements..."
    
    # Check OS
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        OS="Linux"
        print_success "Operating System: Linux"
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        OS="macOS"
        print_success "Operating System: macOS"
    else
        print_error "Unsupported operating system: $OSTYPE"
        print_info "This installer supports macOS and Linux only."
        exit 1
    fi
    
    # Check Node.js
    if command_exists node; then
        NODE_VERSION=$(node --version)
        print_success "Node.js: $NODE_VERSION"
        
        # Check if version is >= 14
        NODE_MAJOR=$(echo $NODE_VERSION | sed 's/v//' | cut -d. -f1)
        if [ "$NODE_MAJOR" -lt 14 ]; then
            print_warning "Node.js 14 or higher is recommended. You have version $NODE_VERSION"
            print_info "Consider updating from https://nodejs.org"
        fi
    else
        print_error "Node.js is not installed"
        print_info "Please install Node.js from https://nodejs.org"
        print_info "Download the LTS (Long Term Support) version"
        
        # Offer to open the website
        read -p "Would you like me to open the Node.js website? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            if [[ "$OS" == "macOS" ]]; then
                open https://nodejs.org
            elif command_exists xdg-open; then
                xdg-open https://nodejs.org
            else
                print_info "Please visit: https://nodejs.org"
            fi
        fi
        exit 1
    fi
    
    # Check npm
    if command_exists npm; then
        NPM_VERSION=$(npm --version)
        print_success "npm: v$NPM_VERSION"
    else
        print_error "npm is not installed (this is unusual - it usually comes with Node.js)"
        exit 1
    fi
    
    # Check npx
    if command_exists npx; then
        print_success "npx is available"
    else
        print_warning "npx not found - will install the package globally instead"
    fi
    
    echo ""
}

# Function to install the package
install_package() {
    print_step "Installing create-claude-vercel-setup..."
    
    if command_exists npx; then
        print_info "Running: npx create-claude-vercel-setup"
        echo ""
        
        # Run the actual package
        if npx create-claude-vercel-setup; then
            print_success "Installation completed successfully!"
        else
            print_error "Installation failed"
            print_info "Try running with verbose output: npx create-claude-vercel-setup --verbose"
            exit 1
        fi
    else
        print_info "Installing package globally first..."
        if npm install -g create-claude-vercel-setup; then
            print_success "Package installed globally"
            print_info "Running setup..."
            
            if create-claude-vercel-setup; then
                print_success "Installation completed successfully!"
            else
                print_error "Setup failed"
                exit 1
            fi
        else
            print_error "Failed to install package globally"
            print_info "You might need to run this script with sudo, or fix npm permissions"
            exit 1
        fi
    fi
}

# Function to provide next steps
show_next_steps() {
    echo ""
    print_step "${PARTY} Setup Complete! What's Next?"
    echo ""
    print_info "Test your installation:"
    echo "  claude --version"
    echo "  vercel --version"
    echo ""
    print_info "Try Claude CLI:"
    echo "  claude \"What is JavaScript?\""
    echo ""
    print_info "Login to Vercel (optional):"
    echo "  vercel login"
    echo ""
    print_info "For Claude Desktop + Vercel integration:"
    echo "  1. Open Claude Desktop"
    echo "  2. Try asking: 'List my Vercel projects'"
    echo "  3. If it doesn't work, check ~/.claude-vercel-mcp/.env"
    echo ""
    print_info "Need help? Check our guides:"
    echo "  • Getting Started: https://github.com/ekodevapps/create-claude-vercel-setup/blob/main/docs/GETTING_STARTED.md"
    echo "  • FAQ: https://github.com/ekodevapps/create-claude-vercel-setup/blob/main/docs/FAQ.md"
    echo "  • Troubleshooting: https://github.com/ekodevapps/create-claude-vercel-setup/blob/main/TROUBLESHOOTING.md"
    echo ""
}

# Function to handle errors
handle_error() {
    print_error "An error occurred during installation"
    print_info "Common solutions:"
    echo "  1. Run the script again (many issues are temporary)"
    echo "  2. Check your internet connection"
    echo "  3. Try: npm cache clean --force"
    echo "  4. Check Node.js is properly installed"
    echo ""
    print_info "Still having trouble? Get help:"
    echo "  • GitHub Issues: https://github.com/ekodevapps/create-claude-vercel-setup/issues"
    echo "  • Include your OS, Node.js version, and error message"
    exit 1
}

# Function to confirm before starting
confirm_installation() {
    echo -e "${CYAN}This script will:${NC}"
    echo "  • Install Claude CLI (if not already installed)"
    echo "  • Install Vercel CLI (if not already installed)"  
    echo "  • Set up Vercel MCP integration"
    echo "  • Configure Claude Desktop integration"
    echo "  • Scan and update your projects (optional)"
    echo ""
    print_warning "This is safe - we backup your configs before making changes"
    echo ""
    
    read -p "Continue with installation? (y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
    echo ""
}

# Main execution
main() {
    # Set up error handling
    trap handle_error ERR
    
    # Show welcome and confirm
    confirm_installation
    
    # Check system requirements
    check_system
    
    # Install the package
    install_package
    
    # Show next steps
    show_next_steps
    
    print_success "${PARTY} Enjoy your new AI-powered development setup!"
}

# Run main function
main "$@"