# Publishing Guide

This guide covers how to publish `create-claude-vercel-setup` to npm.

## Prerequisites

1. **NPM Account**: Ensure you have an npm account
2. **NPM CLI**: Install and login to npm CLI
3. **Git Repository**: Set up GitHub repository
4. **Testing**: Run all tests before publishing

## Setup

### 1. NPM Authentication
```bash
npm login
# Enter your npm credentials
```

### 2. Verify Package Name Availability
```bash
npm search create-claude-vercel-setup
# Should return no results if name is available
```

### 3. Update Package Information
Edit `package.json`:
```json
{
  "name": "create-claude-vercel-setup",
  "repository": {
    "type": "git",
    "url": "https://github.com/ekodevapps/create-claude-vercel-setup.git"
  },
  "homepage": "https://github.com/ekodevapps/create-claude-vercel-setup#readme",
  "bugs": {
    "url": "https://github.com/ekodevapps/create-claude-vercel-setup/issues"
  }
}
```

## Pre-Publishing Steps

### 1. Run Tests
```bash
node scripts/test.js
```

### 2. Test Local Installation
```bash
npm pack
npm install -g create-claude-vercel-setup-1.0.0.tgz
create-claude-vercel-setup --help
npm uninstall -g create-claude-vercel-setup
```

### 3. Test with NPX
```bash
npx ./
```

### 4. Check Package Size
```bash
npm pack --dry-run
```

## Publishing Process

### 1. Version Management
```bash
# Patch version (1.0.0 -> 1.0.1)
npm version patch

# Minor version (1.0.0 -> 1.1.0)
npm version minor

# Major version (1.0.0 -> 2.0.0)
npm version major
```

### 2. Publish to NPM
```bash
# First time publishing
npm publish

# Publishing updates
npm publish

# Publishing with tag (beta, alpha, etc.)
npm publish --tag beta
```

### 3. Verify Publication
```bash
npm info create-claude-vercel-setup
npx create-claude-vercel-setup --version
```

## Post-Publishing

### 1. Create GitHub Release
1. Go to GitHub repository
2. Create new release with version tag
3. Add release notes
4. Attach any binaries if needed

### 2. Update Documentation
- Update README.md with latest version info
- Update any version references
- Update changelog

### 3. Test Installation
```bash
# Test fresh installation
npx create-claude-vercel-setup@latest
```

## Version Strategy

Use semantic versioning (semver):
- **MAJOR**: Breaking changes
- **MINOR**: New features, backward compatible
- **PATCH**: Bug fixes, backward compatible

Example versions:
- `1.0.0` - Initial release
- `1.0.1` - Bug fix
- `1.1.0` - New feature
- `2.0.0` - Breaking change

## Distribution Tags

- `latest` - Stable release (default)
- `beta` - Beta testing
- `alpha` - Alpha testing
- `next` - Development builds

```bash
# Publish to specific tag
npm publish --tag beta

# Move tag to specific version
npm dist-tag add create-claude-vercel-setup@1.1.0 latest
```

## CI/CD Setup (Optional)

### GitHub Actions
Create `.github/workflows/publish.yml`:

```yaml
name: Publish to NPM

on:
  release:
    types: [published]

jobs:
  publish:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: 18
          registry-url: 'https://registry.npmjs.org'
      - run: npm ci
      - run: npm test
      - run: npm publish
        env:
          NODE_AUTH_TOKEN: ${{ secrets.NPM_TOKEN }}
```

## Maintenance

### Regular Updates
- Monitor for security vulnerabilities
- Update dependencies regularly
- Test with latest Node.js versions
- Keep documentation current

### Issue Management
- Respond to GitHub issues promptly
- Triage bug reports vs feature requests
- Maintain backward compatibility when possible

## Troubleshooting Publishing

### "Package already exists"
- Check if name is taken
- Use scoped package: `@username/create-claude-vercel-setup`

### "Permission denied"
- Verify npm login: `npm whoami`
- Check package permissions if organization package

### "Version already published"
- Increment version number
- Cannot republish same version

### "Invalid package.json"
- Validate JSON syntax
- Check required fields (name, version, main)

## Best Practices

1. **Test thoroughly** before publishing
2. **Use semantic versioning** consistently
3. **Write clear changelog** for each version
4. **Maintain backward compatibility** when possible
5. **Monitor package usage** and issues
6. **Keep dependencies updated** and secure
7. **Document breaking changes** clearly
8. **Provide migration guides** for major versions

## Resources

- [NPM Publishing Guide](https://docs.npmjs.com/packages-and-modules/contributing-packages-to-the-registry)
- [Semantic Versioning](https://semver.org/)
- [NPX Documentation](https://docs.npmjs.com/cli/v7/commands/npx)
- [GitHub Actions](https://docs.github.com/en/actions)

---

Ready to publish? Follow the steps above and welcome to the npm registry! 🚀