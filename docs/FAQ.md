# ❓ Frequently Asked Questions

## General Questions

### What exactly does this tool do?
This tool automatically sets up two powerful development tools:
1. **Claude CLI** - Talk to AI directly from your terminal
2. **Vercel integration** - Deploy websites with AI assistance

Think of it as having an AI assistant that can also manage your web deployments.

### Is this safe to use?
Yes! The tool:
- ✅ Only installs official, trusted packages
- ✅ Backs up your configs before making changes  
- ✅ Shows you what it will do before doing it (with `--dry-run`)
- ✅ Provides rollback functionality
- ✅ Is open source - you can see exactly what it does

### Do I need coding experience?
Not at all! This tool is designed for beginners. You just need:
- Basic computer skills (opening applications, following instructions)
- Willingness to learn
- A few minutes of time

## Installation Questions

### "I don't have Node.js installed"
No problem! Here's how to install it:

1. Go to [nodejs.org](https://nodejs.org)
2. Download the **LTS version** (the recommended one)
3. Install it like any normal program
4. Restart your terminal
5. Test: `node --version`

### "The installation failed"
Try these steps in order:

1. **Run again** - Many issues are temporary:
   ```bash
   npx create-claude-vercel-setup
   ```

2. **Clear npm cache**:
   ```bash
   npm cache clean --force
   ```

3. **Try verbose mode** to see what's happening:
   ```bash
   npx create-claude-vercel-setup --verbose
   ```

4. **Check our [Troubleshooting Guide](../TROUBLESHOOTING.md)**

### "I get permission errors"
This usually means npm permissions need fixing:

**On Mac/Linux:**
```bash
sudo chown -R $(whoami) $(npm config get prefix)/{lib/node_modules,bin,share}
```

**Alternative: Use NPX** (no permission issues):
```bash
npx create-claude-vercel-setup
```

### "Command not found: npx"
Your npm might be old. Update it:
```bash
npm install -g npm@latest
```

Or install Node.js again from [nodejs.org](https://nodejs.org).

## Usage Questions

### How do I know if it worked?
After installation, try these commands:

```bash
# Check Claude CLI
claude --version

# Check Vercel CLI
vercel --version

# Test Claude (should respond to your question)
claude "What is 2+2?"
```

### What's a Vercel token and do I need one?
A **Vercel token** lets Claude manage your deployments. You need it for:
- Deploying websites via Claude commands
- Managing environment variables
- Viewing deployment logs

**To get one:**
1. Go to [vercel.com/account/tokens](https://vercel.com/account/tokens)
2. Sign up for free if needed
3. Click "Create Token" 
4. Copy the long text string
5. Add it when prompted, or later in `~/.claude-vercel-mcp/.env`

**You can skip it initially** and add it later!

### Can I use this with my existing projects?
Yes! The tool:
- ✅ Scans your projects for Claude-related dependencies
- ✅ Updates them to the latest versions
- ✅ Backs up your original files
- ✅ Won't break existing functionality

### What if I already have Claude CLI installed?
No problem! The tool will:
- Update to the latest version
- Keep your existing configuration
- Add the new Vercel integration features

## Technical Questions

### What operating systems are supported?
Currently supported:
- ✅ **macOS** - Full support
- ✅ **Linux** - Full support  
- ⚠️ **Windows** - Coming soon! Try WSL for now

### What's MCP?
**MCP (Model Context Protocol)** is how Claude Desktop talks to other services like Vercel.

Think of it as a "translator" that lets Claude:
- List your projects
- Deploy your websites
- Manage your settings
- View your logs

### Do I need Claude Desktop?
For the full AI-deployment experience, yes. But you can still use:
- Claude CLI from terminal
- Vercel CLI for deployments
- All the individual tools

Claude Desktop gives you the magical "Deploy my project" voice commands.

### Where are my configs stored?
The tool creates these files:
- `~/.config/claude/claude_desktop_config.json` - Claude Desktop settings
- `~/.claude-vercel-mcp/.env` - Your Vercel token
- `~/.claude-vercel-setup-backup/` - Backups of your old configs

## Troubleshooting

### "It's asking questions I don't understand"
Just press **Enter** for the default answer! The defaults work great for beginners.

You can always run the setup again later with different options.

### "I see a lot of text scrolling by"
That's normal! The tool is:
- Installing packages
- Configuring settings  
- Testing connections

Only worry if you see **"ERROR"** or **"FAILED"** messages.

### "Everything installed but Claude commands don't work"
Try these steps:

1. **Restart your terminal completely**

2. **Check if it's in your PATH**:
   ```bash
   which claude
   which vercel
   ```

3. **Try the full path**:
   ```bash
   $(npm config get prefix)/bin/claude --version
   ```

4. **Reinstall if needed**:
   ```bash
   npx create-claude-vercel-setup --update
   ```

### "Claude Desktop doesn't see my Vercel projects"
This means the MCP integration isn't working:

1. **Restart Claude Desktop completely**
2. **Check your token**: Edit `~/.claude-vercel-mcp/.env`
3. **Test the MCP server**:
   ```bash
   cd ~/.claude-vercel-mcp
   npm start
   ```

## Best Practices

### Should I run this multiple times?
You can! The tool is designed to be run repeatedly:
- Updates your tools to latest versions
- Fixes configuration issues
- Safe to run anytime

### How do I stay updated?
```bash
# Update the setup tool and reinstall
npx create-claude-vercel-setup@latest --update
```

### Can I customize the installation?
Yes! Use these flags:
- `--dry-run` - Preview changes without applying
- `--verbose` - See detailed output
- `--update` - Update existing installation
- Individual prompts let you skip components

## Advanced Questions

### Can I use this in CI/CD?
The tool is designed for local development setup. For automated deployments, use:
- Vercel's GitHub integration
- GitHub Actions
- Direct Vercel CLI commands

### How do I uninstall everything?
```bash
# Rollback configs
npx create-claude-vercel-setup --rollback

# Remove global packages
npm uninstall -g @anthropic-ai/claude-code vercel

# Remove MCP server
rm -rf ~/.claude-vercel-mcp

# Remove configs (optional)
rm -rf ~/.config/claude
```

### Can I contribute to this project?
Absolutely! We welcome:
- Bug reports
- Feature requests  
- Documentation improvements
- Code contributions

See our [Contributing Guide](../CONTRIBUTING.md) (coming soon).

## Still Need Help?

If your question isn't answered here:

1. **Search [existing issues](https://github.com/ekodevapps/create-claude-vercel-setup/issues)**
2. **Check our [Troubleshooting Guide](../TROUBLESHOOTING.md)**
3. **Create a [new issue](https://github.com/ekodevapps/create-claude-vercel-setup/issues/new)**

When asking for help, include:
- Your operating system
- Node.js version (`node --version`)
- The exact error message
- What you were trying to do

We're here to help! 🚀

---

*Have a question not covered here? [Let us know!](https://github.com/ekodevapps/create-claude-vercel-setup/issues)*