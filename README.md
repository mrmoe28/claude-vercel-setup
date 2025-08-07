# 🚀 create-claude-vercel-setup

[![npm version](https://badge.fury.io/js/create-claude-vercel-setup.svg)](https://badge.fury.io/js/create-claude-vercel-setup)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub Actions](https://github.com/ekodevapps/create-claude-vercel-setup/workflows/Test%20Suite/badge.svg)](https://github.com/ekodevapps/create-claude-vercel-setup/actions)

**The easiest way to set up Claude CLI with Vercel integration** - designed for everyone from complete beginners to experienced developers.

> 🎯 **Perfect for beginners!** Never used a terminal before? No problem! Our interactive setup guides you through everything.

## ✨ Features

🚀 **One-command setup** - Complete Claude + Vercel integration in minutes  
🔧 **Interactive configuration** - Guided setup with smart defaults  
🔄 **Auto-updates** - Keeps your tools and dependencies current  
🔍 **Project scanning** - Automatically updates existing Claude-related projects  
✅ **Verification** - Built-in testing and troubleshooting  
🔙 **Rollback support** - Safe configuration with backup/restore  
📚 **Beginner-friendly docs** - Step-by-step guides and explanations
🛡️ **Safety first** - Dry-run mode, backups, and easy rollback

## 🏁 Quick Start (3 Ways)

### 🌟 **Super Easy (Recommended for Beginners)**
```bash
npx create-claude-vercel-setup
```

### 🔧 **One-Click Install (Mac/Linux)**
```bash
curl -sSL https://raw.githubusercontent.com/ekodevapps/create-claude-vercel-setup/main/scripts/install.sh | bash
```

### 📥 **Git Clone (Developers)**
```bash
git clone https://github.com/ekodevapps/create-claude-vercel-setup.git
cd create-claude-vercel-setup
npm install && npm start
```

That's it! The interactive setup will guide you through everything.

## What It Does

This tool automatically sets up:

1. **Claude CLI** - Latest version of `@anthropic-ai/claude-code`
2. **Vercel CLI** - Latest Vercel command-line tools
3. **Vercel MCP Server** - Enables Claude to manage your Vercel deployments
4. **Claude Desktop Integration** - Configures MCP for seamless Vercel access
5. **Project Updates** - Updates existing Claude-related dependencies

## Usage

### Basic Setup
```bash
npx create-claude-vercel-setup
```

### Advanced Options
```bash
# Preview changes without applying them
npx create-claude-vercel-setup --dry-run

# Update existing installation
npx create-claude-vercel-setup --update

# Verbose output for troubleshooting
npx create-claude-vercel-setup --verbose

# Rollback to previous configuration
npx create-claude-vercel-setup --rollback
```

## 📋 Prerequisites

**Don't worry if you don't have these yet - we'll help you install them!**

- **Node.js** 14.0.0 or higher ([Download here](https://nodejs.org))
- **Operating System**: 
  - ✅ macOS (Full support)
  - ✅ Linux (Full support)  
  - ⚠️ Windows (Use our [PowerShell script](scripts/install-windows.ps1))
- **Git** (Usually comes with Node.js)
- **5 minutes** of your time

### 🆘 Never Used a Terminal?

No problem! Here's how to open it:
- **Mac**: Press `Cmd + Space`, type "Terminal", press Enter
- **Linux**: Press `Ctrl + Alt + T`
- **Windows**: Press `Win + R`, type "powershell", press Enter

Check our [Complete Beginner's Guide](docs/GETTING_STARTED.md) for detailed help!

## Post-Setup

After running the setup tool, you'll be able to:

### Use Claude Desktop with Vercel
- "List my Vercel projects"
- "Deploy [project-name] to Vercel"
- "Show deployment logs for [deployment-id]"
- "Set environment variable KEY=value for [project-name]"

### Use Claude CLI Enhanced Features
```bash
# Standard Claude CLI commands work as before
claude "Help me debug this React component"

# Plus new Vercel integration capabilities through MCP
# (Available in Claude Desktop)
```

## Configuration Files

The tool creates and manages these configuration files:

- `~/.config/claude/claude_desktop_config.json` - Claude Desktop MCP settings
- `~/.claude-vercel-mcp/.env` - Vercel API token and server config
- `~/.claude-vercel-setup-backup/` - Configuration backups

## Vercel API Token Setup

1. Visit [Vercel Account Tokens](https://vercel.com/account/tokens)
2. Create a new token with appropriate permissions
3. Add it to `~/.claude-vercel-mcp/.env`:
   ```
   VERCEL_TOKEN=your_token_here
   ```

## Troubleshooting

### MCP Server Issues
```bash
# Test the MCP server manually
cd ~/.claude-vercel-mcp
npm start
```

### Claude Desktop Not Connecting
1. Restart Claude Desktop after setup
2. Check MCP configuration: `~/.config/claude/claude_desktop_config.json`
3. Verify Vercel token in: `~/.claude-vercel-mcp/.env`

### Installation Problems
```bash
# Run with verbose output
npx create-claude-vercel-setup --verbose

# Check system requirements
npx create-claude-vercel-setup --dry-run
```

### Rollback Configuration
```bash
# Restore previous settings
npx create-claude-vercel-setup --rollback
```

## Development

### Local Development
```bash
git clone https://github.com/ekodevapps/create-claude-vercel-setup.git
cd create-claude-vercel-setup
npm install
npm start
```

### Testing
```bash
npm test
```

## Contributing

Contributions are welcome! Please read our [contributing guidelines](CONTRIBUTING.md) first.

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

MIT © [EKO Dev Apps](https://github.com/ekodevapps)

## 📚 Documentation & Help

### 👶 **New to Development?**
- 📖 [Complete Beginner's Guide](docs/GETTING_STARTED.md) - Start here!
- ❓ [FAQ](docs/FAQ.md) - Common questions answered
- 📝 [Glossary](docs/GLOSSARY.md) - Tech terms explained simply

### 🔧 **Having Issues?**
- 🚨 [Troubleshooting Guide](TROUBLESHOOTING.md) - Fix common problems
- 🔍 [Verification Script](scripts/verify.sh) - Check your setup
- 🐛 [Report bugs](https://github.com/ekodevapps/create-claude-vercel-setup/issues)

### 🚀 **For Developers**
- 💡 [Request features](https://github.com/ekodevapps/create-claude-vercel-setup/issues)
- 📦 [Publishing Guide](PUBLISHING.md) - Contribute to the project
- 🧪 [Run tests](scripts/test.js) - Verify your contributions

### 💬 **Get Help**
- **Stuck?** [Ask for help](https://github.com/ekodevapps/create-claude-vercel-setup/issues/new?template=help_wanted.md)
- **Found a bug?** [Report it](https://github.com/ekodevapps/create-claude-vercel-setup/issues/new?template=bug_report.md)  
- **Have an idea?** [Request a feature](https://github.com/ekodevapps/create-claude-vercel-setup/issues/new?template=feature_request.md)

## Related Projects

- [Claude Code](https://claude.ai/code) - Official Claude CLI
- [Vercel CLI](https://vercel.com/docs/cli) - Vercel command-line interface  
- [MCP Vercel](https://github.com/nganiet/mcp-vercel) - Vercel MCP server

---

**Made with ❤️ for the Claude and Vercel communities**