# 🌟 Basic Setup Example

This example shows you exactly what happens during a typical installation for a complete beginner.

## What This Example Shows

- Step-by-step installation process
- What questions you'll be asked
- What output you'll see
- How to verify everything works

## Before You Start

Make sure you have:
- ✅ A Mac or Linux computer
- ✅ Node.js installed ([get it here](https://nodejs.org))
- ✅ A few minutes of time
- ✅ Internet connection

## Step 1: Run the Installer

Open your terminal and run:

```bash
npx create-claude-vercel-setup
```

## Step 2: Answer the Questions

You'll see something like this:

```
🚀 Claude CLI + Vercel Setup Tool
Automated setup for Claude CLI with Vercel integration

✔ System requirements met

📝 Configuration Setup
? Install/update Claude CLI? (Y/n) Y
? Install/update Vercel CLI? (Y/n) Y  
? Set up Vercel MCP integration? (Y/n) Y
? Vercel API token (leave empty to configure later): [just press Enter]
? Scan and update existing Claude-related projects? (Y/n) Y
? Projects directory to scan: /Users/yourname/Desktop [press Enter for default]
```

**For beginners**: Just press Enter for all questions! The defaults are perfect for getting started.

## Step 3: Watch the Magic Happen

You'll see output like this:

```
Creating configuration backup...
✔ Backup created: /Users/yourname/.claude-vercel-setup-backup/backup-2024-08-07T18-30-15-123Z

Installing Claude CLI...
✔ Claude CLI installed: 1.0.70 (Claude Code)

Installing Vercel CLI...  
✔ Vercel CLI installed: 32.3.0

Setting up Vercel MCP server...
✔ Vercel MCP server cloned successfully
✔ MCP server dependencies installed
✔ MCP server configured

Configuring Claude Desktop MCP integration...
✔ Claude Desktop MCP integration configured

Scanning for Claude-related projects...
✔ No Claude-related projects found

Verifying installation...
✔ Installation verified successfully

✅ Setup Summary:
  • Claude CLI: 1.0.70 (Claude Code)
  • Vercel CLI: 32.3.0
  • Vercel MCP server configured
  • Claude Desktop MCP integration set up

✅ Setup completed successfully!
```

## Step 4: Test Everything Works

### Test Claude CLI
```bash
claude --version
# Should show: 1.0.70 (Claude Code)

claude "What is 2+2?"
# Should respond with an answer about math
```

### Test Vercel CLI
```bash
vercel --version
# Should show: 32.3.0 or similar

vercel login
# Opens browser to log into your Vercel account
```

### Test Claude Desktop (if you have it)

1. Open Claude Desktop
2. Try asking: "What Vercel projects do I have?"
3. If you haven't set up a Vercel token, it will tell you how

## What Just Happened?

The installer just set up:

1. **Claude CLI** - So you can chat with AI from your terminal
2. **Vercel CLI** - So you can deploy websites easily  
3. **MCP Server** - The bridge that lets Claude talk to Vercel
4. **Configuration** - All the settings to make them work together

## Common Questions

### "I got an error!"
Don't panic! Try:
1. Run the command again (many errors are temporary)
2. Check our [FAQ](../../docs/FAQ.md)
3. Use the verify script: `bash scripts/verify.sh`

### "What if I want to change something?"
You can run the installer again anytime:
```bash
npx create-claude-vercel-setup --update
```

### "How do I add my Vercel token?"
Edit this file: `~/.claude-vercel-mcp/.env`
Add your token like: `VERCEL_TOKEN=your_token_here`

### "Where can I get a Vercel token?"
1. Go to [vercel.com/account/tokens](https://vercel.com/account/tokens)
2. Click "Create Token"
3. Copy the long text that appears
4. Add it to your `.env` file

## What's Next?

Now that everything is set up:

1. **Learn the basics**: Check our [Getting Started Guide](../../docs/GETTING_STARTED.md)
2. **Try some commands**: Experiment with Claude CLI and Vercel CLI
3. **Deploy something**: Create a simple website and deploy it
4. **Ask for help**: Join our community if you get stuck

## Troubleshooting This Example

### "npx command not found"
Your npm might be old. Update Node.js from [nodejs.org](https://nodejs.org).

### "Permission denied"  
On Mac/Linux, try:
```bash
sudo chown -R $(whoami) $(npm config get prefix)/{lib/node_modules,bin,share}
```

### "Network timeout"
Check your internet connection and try again.

### "Still not working"
Use our verification script:
```bash
curl -sSL https://raw.githubusercontent.com/ekodevapps/create-claude-vercel-setup/main/scripts/verify.sh | bash
```

---

**🎉 Congratulations!** You've successfully set up Claude CLI with Vercel integration. You're now ready to use AI-powered development tools like a pro!

*Questions about this example? [Ask us!](https://github.com/ekodevapps/create-claude-vercel-setup/issues)*