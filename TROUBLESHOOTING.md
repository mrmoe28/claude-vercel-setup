# Troubleshooting Guide

This guide covers common issues and solutions for `create-claude-vercel-setup`.

## Installation Issues

### "Node.js 14.0.0 or higher is required"

**Problem**: Your Node.js version is too old.

**Solution**: 
```bash
# Update Node.js using nvm (recommended)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install node
nvm use node

# Or download from nodejs.org
# https://nodejs.org/
```

### "Permission denied" during npm install

**Problem**: Insufficient permissions for global npm packages.

**Solution**:
```bash
# Fix npm permissions (macOS/Linux)
sudo chown -R $(whoami) $(npm config get prefix)/{lib/node_modules,bin,share}

# Or use npx instead of global install
npx create-claude-vercel-setup
```

### "Command not found: git"

**Problem**: Git is not installed.

**Solution**:
```bash
# macOS
xcode-select --install

# Linux (Ubuntu/Debian)
sudo apt update && sudo apt install git

# Linux (CentOS/RHEL)
sudo yum install git
```

## Claude CLI Issues

### Claude CLI installation fails

**Problem**: NPM package installation errors.

**Solution**:
```bash
# Clear npm cache
npm cache clean --force

# Try manual installation
npm install -g @anthropic-ai/claude-code@latest

# Check if it's in PATH
which claude
```

### "claude: command not found"

**Problem**: Claude CLI not in PATH.

**Solution**:
```bash
# Find where npm installs global packages
npm config get prefix

# Add to PATH (add to ~/.bashrc or ~/.zshrc)
export PATH="$(npm config get prefix)/bin:$PATH"

# Reload shell
source ~/.bashrc  # or ~/.zshrc
```

### Claude CLI hangs on startup

**Problem**: Existing hanging processes.

**Solution**:
```bash
# Kill hanging processes
ps aux | grep claude
kill [process_id]

# Try starting fresh
claude --version
```

## Vercel CLI Issues

### Vercel CLI authentication fails

**Problem**: Not logged into Vercel account.

**Solution**:
```bash
# Login to Vercel
vercel login

# Or use token-based auth
vercel --token your_token_here
```

### "No access to team/project"

**Problem**: Insufficient permissions for Vercel resources.

**Solution**:
1. Check team membership in Vercel dashboard
2. Request appropriate permissions from team admin
3. Verify correct team is selected: `vercel switch`

## MCP Integration Issues

### MCP server fails to start

**Problem**: Dependencies or configuration issues.

**Solution**:
```bash
# Check MCP server setup
cd ~/.claude-vercel-mcp
npm install
npm start

# Check for missing dependencies
npm audit
npm audit fix
```

### "VERCEL_TOKEN not configured"

**Problem**: Missing or invalid Vercel API token.

**Solution**:
1. Get token from: https://vercel.com/account/tokens
2. Edit `~/.claude-vercel-mcp/.env`:
   ```
   VERCEL_TOKEN=your_token_here
   ```
3. Restart MCP server

### Claude Desktop doesn't recognize MCP

**Problem**: Configuration not loaded or Claude needs restart.

**Solution**:
1. Verify configuration:
   ```bash
   cat ~/.config/claude/claude_desktop_config.json
   ```
2. Restart Claude Desktop completely
3. Check Claude Desktop logs (Help → Troubleshooting)

### "Module not found" errors in MCP server

**Problem**: Node modules not installed properly.

**Solution**:
```bash
cd ~/.claude-vercel-mcp
rm -rf node_modules package-lock.json
npm install
```

## Project Update Issues

### Projects not found during scanning

**Problem**: Incorrect project directory or no Claude-related projects.

**Solution**:
1. Verify project directory exists
2. Check if projects have `package.json` files
3. Look for Claude/Anthropic dependencies manually

### Package.json parsing errors

**Problem**: Malformed JSON in project files.

**Solution**:
```bash
# Validate JSON syntax
node -e "JSON.parse(require('fs').readFileSync('package.json', 'utf8'))"

# Use online JSON validator
# https://jsonlint.com/
```

### Dependency update failures

**Problem**: Version conflicts or network issues.

**Solution**:
```bash
# Clear package manager cache
npm cache clean --force
# or
yarn cache clean

# Update with force flag
npm update --force
# or
yarn upgrade --latest
```

## Configuration Issues

### Backup/restore fails

**Problem**: File permissions or disk space.

**Solution**:
```bash
# Check disk space
df -h

# Check permissions
ls -la ~/.claude-vercel-setup-backup

# Fix permissions
chmod -R 755 ~/.claude-vercel-setup-backup
```

### Configuration files corrupted

**Problem**: Invalid JSON or file corruption.

**Solution**:
```bash
# Restore from backup
npx create-claude-vercel-setup --rollback

# Or recreate configuration
rm ~/.config/claude/claude_desktop_config.json
npx create-claude-vercel-setup --update
```

## Network Issues

### Git clone fails

**Problem**: Network connectivity or GitHub access.

**Solution**:
```bash
# Test connectivity
ping github.com

# Try HTTPS instead of SSH
git config --global url."https://github.com/".insteadOf git@github.com:

# Use different network or VPN
```

### NPM registry timeout

**Problem**: Slow or unreliable internet connection.

**Solution**:
```bash
# Increase timeout
npm config set registry https://registry.npmjs.org/
npm config set timeout 60000

# Try alternative registry
npm config set registry https://registry.npm.taobao.org/
```

## Debugging Tips

### Enable verbose logging

```bash
npx create-claude-vercel-setup --verbose
```

### Run in dry-run mode

```bash
npx create-claude-vercel-setup --dry-run
```

### Check system information

```bash
# Node version
node --version

# NPM version
npm --version

# Operating system
uname -a

# Available disk space
df -h ~
```

### Manual testing

```bash
# Test Claude CLI
claude --version

# Test Vercel CLI  
vercel --version

# Test MCP server
cd ~/.claude-vercel-mcp && npm start

# Test Vercel API
curl -H "Authorization: Bearer YOUR_TOKEN" https://api.vercel.com/v2/user
```

## Getting Help

If you're still experiencing issues:

1. **Check existing issues**: https://github.com/ekodevapps/create-claude-vercel-setup/issues
2. **Create new issue**: Include:
   - Operating system and version
   - Node.js version (`node --version`)
   - Full error message
   - Steps to reproduce
   - Output from `npx create-claude-vercel-setup --verbose --dry-run`

3. **Provide logs**:
   ```bash
   # Run with full logging
   npx create-claude-vercel-setup --verbose 2>&1 | tee setup.log
   ```

## Common Solutions Summary

| Issue | Quick Fix |
|-------|-----------|
| Permission denied | `sudo chown -R $(whoami) $(npm config get prefix)/*` |
| Command not found | Check PATH, reinstall package |
| Module not found | `npm install` in relevant directory |
| JSON parse error | Validate JSON syntax |
| Network timeout | Increase timeout, try different network |
| MCP not working | Restart Claude Desktop, check config |
| Token issues | Regenerate token, update .env file |

For more help, visit our [GitHub repository](https://github.com/ekodevapps/create-claude-vercel-setup) or [documentation wiki](https://github.com/ekodevapps/create-claude-vercel-setup/wiki).