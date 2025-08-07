# 🚀 Create Claude Vercel Setup - Windows PowerShell Installer
# Easy installation script for Windows users

# Enable strict mode
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Colors and emojis for Windows Terminal
$Colors = @{
    Red    = "Red"
    Green  = "Green"
    Yellow = "Yellow"
    Blue   = "Blue"
    Cyan   = "Cyan"
    Gray   = "Gray"
}

function Write-ColorText {
    param(
        [string]$Text,
        [string]$Color = "White"
    )
    Write-Host $Text -ForegroundColor $Color
}

function Write-Step {
    param([string]$Message)
    Write-ColorText "🔵 $Message" $Colors.Blue
}

function Write-Success {
    param([string]$Message)
    Write-ColorText "✅ $Message" $Colors.Green
}

function Write-Error {
    param([string]$Message)
    Write-ColorText "❌ $Message" $Colors.Red
}

function Write-Warning {
    param([string]$Message)
    Write-ColorText "⚠️ $Message" $Colors.Yellow
}

function Write-Info {
    param([string]$Message)
    Write-ColorText "ℹ️ $Message" $Colors.Cyan
}

function Test-CommandExists {
    param([string]$Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

Write-ColorText "🚀 Welcome to Claude + Vercel Setup for Windows!" $Colors.Blue
Write-ColorText "This script will help you set up Claude CLI with Vercel integration.`n" $Colors.Cyan

# Check system requirements
function Test-SystemRequirements {
    Write-Step "Checking system requirements..."
    
    # Check Windows version
    $WindowsVersion = [System.Environment]::OSVersion.Version
    Write-Success "Windows Version: $($WindowsVersion.Major).$($WindowsVersion.Minor)"
    
    # Check PowerShell version
    $PSVersionTable.PSVersion | Out-Null
    Write-Success "PowerShell Version: $($PSVersionTable.PSVersion)"
    
    # Check Node.js
    if (Test-CommandExists "node") {
        $NodeVersion = node --version
        Write-Success "Node.js: $NodeVersion"
        
        # Check if version is >= 14
        $NodeMajor = [int]($NodeVersion -replace 'v', '' -split '\.')[0]
        if ($NodeMajor -lt 14) {
            Write-Warning "Node.js 14 or higher is recommended. You have version $NodeVersion"
            Write-Info "Consider updating from https://nodejs.org"
        }
    }
    else {
        Write-Error "Node.js is not installed"
        Write-Info "Please install Node.js from https://nodejs.org"
        Write-Info "Download the LTS (Long Term Support) version"
        
        $Response = Read-Host "Would you like me to open the Node.js website? (y/n)"
        if ($Response -eq "y" -or $Response -eq "Y") {
            Start-Process "https://nodejs.org"
        }
        exit 1
    }
    
    # Check npm
    if (Test-CommandExists "npm") {
        $NpmVersion = npm --version
        Write-Success "npm: v$NpmVersion"
    }
    else {
        Write-Error "npm is not installed (this is unusual - it usually comes with Node.js)"
        exit 1
    }
    
    # Check npx
    if (Test-CommandExists "npx") {
        Write-Success "npx is available"
    }
    else {
        Write-Warning "npx not found - will install the package globally instead"
    }
    
    Write-Host ""
}

# Install the package
function Install-Package {
    Write-Step "Installing create-claude-vercel-setup..."
    
    if (Test-CommandExists "npx") {
        Write-Info "Running: npx create-claude-vercel-setup"
        Write-Host ""
        
        try {
            # Run the actual package
            npx create-claude-vercel-setup
            Write-Success "Installation completed successfully!"
        }
        catch {
            Write-Error "Installation failed"
            Write-Info "Try running with verbose output: npx create-claude-vercel-setup --verbose"
            exit 1
        }
    }
    else {
        Write-Info "Installing package globally first..."
        try {
            npm install -g create-claude-vercel-setup
            Write-Success "Package installed globally"
            Write-Info "Running setup..."
            
            create-claude-vercel-setup
            Write-Success "Installation completed successfully!"
        }
        catch {
            Write-Error "Failed to install package globally"
            Write-Info "You might need to run PowerShell as Administrator"
            exit 1
        }
    }
}

# Show next steps
function Show-NextSteps {
    Write-Host ""
    Write-Step "🎉 Setup Complete! What's Next?"
    Write-Host ""
    
    Write-Info "Test your installation:"
    Write-Host "  claude --version"
    Write-Host "  vercel --version"
    Write-Host ""
    
    Write-Info "Try Claude CLI:"
    Write-Host "  claude `"What is JavaScript?`""
    Write-Host ""
    
    Write-Info "Login to Vercel (optional):"
    Write-Host "  vercel login"
    Write-Host ""
    
    Write-Info "For Claude Desktop + Vercel integration:"
    Write-Host "  1. Install Claude Desktop from https://claude.ai/desktop"
    Write-Host "  2. Try asking: 'List my Vercel projects'"
    Write-Host "  3. If it doesn't work, check ~/.claude-vercel-mcp/.env"
    Write-Host ""
    
    Write-Info "Need help? Check our guides:"
    Write-Host "  • Getting Started: https://github.com/ekodevapps/create-claude-vercel-setup/blob/main/docs/GETTING_STARTED.md"
    Write-Host "  • FAQ: https://github.com/ekodevapps/create-claude-vercel-setup/blob/main/docs/FAQ.md"
    Write-Host "  • Troubleshooting: https://github.com/ekodevapps/create-claude-vercel-setup/blob/main/TROUBLESHOOTING.md"
    Write-Host ""
}

# Handle errors
function Handle-Error {
    Write-Error "An error occurred during installation"
    Write-Info "Common solutions:"
    Write-Host "  1. Run the script again (many issues are temporary)"
    Write-Host "  2. Check your internet connection"
    Write-Host "  3. Try: npm cache clean --force"
    Write-Host "  4. Run PowerShell as Administrator"
    Write-Host "  5. Check Node.js is properly installed"
    Write-Host ""
    
    Write-Info "Still having trouble? Get help:"
    Write-Host "  • GitHub Issues: https://github.com/ekodevapps/create-claude-vercel-setup/issues"
    Write-Host "  • Include your Windows version, Node.js version, and error message"
    exit 1
}

# Confirm before starting
function Confirm-Installation {
    Write-ColorText "This script will:" $Colors.Cyan
    Write-Host "  • Install Claude CLI (if not already installed)"
    Write-Host "  • Install Vercel CLI (if not already installed)"
    Write-Host "  • Set up Vercel MCP integration"
    Write-Host "  • Configure Claude Desktop integration"
    Write-Host "  • Scan and update your projects (optional)"
    Write-Host ""
    
    Write-Warning "This is safe - we backup your configs before making changes"
    Write-Host ""
    
    $Response = Read-Host "Continue with installation? (y/n)"
    if ($Response -ne "y" -and $Response -ne "Y") {
        Write-Host "Installation cancelled."
        exit 0
    }
    Write-Host ""
}

# Main execution
function Main {
    try {
        # Show welcome and confirm
        Confirm-Installation
        
        # Check system requirements
        Test-SystemRequirements
        
        # Install the package
        Install-Package
        
        # Show next steps
        Show-NextSteps
        
        Write-Success "🎉 Enjoy your new AI-powered development setup!"
    }
    catch {
        Handle-Error
    }
}

# Run main function
Main