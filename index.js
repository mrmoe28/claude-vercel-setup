#!/usr/bin/env node

const { Command } = require('commander');
const chalk = require('chalk');
const ora = require('ora');
const inquirer = require('inquirer').default || require('inquirer');
const path = require('path');
const fs = require('fs-extra');
const { command: execaCommand } = require('execa');
const os = require('os');

const ClaudeInstaller = require('./lib/installer');
const VercelMCP = require('./lib/vercel-mcp');
const ClaudeConfig = require('./lib/claude-config');
const Validator = require('./lib/validator');

class ClaudeVercelSetup {
  constructor() {
    this.program = new Command();
    this.spinner = ora();
    this.config = {};
    this.backupDir = path.join(os.homedir(), '.claude-vercel-setup-backup');
  }

  async init() {
    this.program
      .name('create-claude-vercel-setup')
      .description('Automated setup tool for Claude CLI + Vercel integration')
      .version('1.0.0')
      .option('-d, --dry-run', 'Preview changes without applying them')
      .option('-v, --verbose', 'Enable verbose logging')
      .option('-u, --update', 'Update existing installation')
      .option('-r, --rollback', 'Rollback to previous configuration')
      .parse();

    const options = this.program.opts();
    
    console.log(chalk.blue.bold('🚀 Claude CLI + Vercel Setup Tool'));
    console.log(chalk.gray('Automated setup for Claude CLI with Vercel integration\n'));

    if (options.rollback) {
      return await this.rollback();
    }

    if (options.dryRun) {
      console.log(chalk.yellow('📋 DRY RUN MODE - No changes will be made\n'));
    }

    await this.checkSystem();
    await this.gatherConfig();
    
    if (options.dryRun) {
      await this.previewChanges();
      return;
    }

    await this.createBackup();
    await this.performSetup();
    await this.verify();
    
    console.log(chalk.green.bold('\n🎉 Setup completed successfully!'));
    console.log(chalk.cyan('✨ You now have Claude CLI with Vercel integration!'));
    console.log(chalk.gray('\n💡 Quick test commands:'));
    console.log(chalk.gray('   claude --version'));
    console.log(chalk.gray('   vercel --version'));
    console.log(chalk.gray('   claude "What is 2+2?"'));
    console.log(chalk.cyan('\n🔄 To update later: npx create-claude-vercel-setup --update'));
  }

  async checkSystem() {
    this.spinner.start('Checking system requirements...');
    
    try {
      // Check Node.js version
      const nodeVersion = process.version;
      if (!require('semver').gte(nodeVersion, '14.0.0')) {
        throw new Error('Node.js 14.0.0 or higher is required');
      }

      // Check operating system
      const platform = os.platform();
      if (!['darwin', 'linux'].includes(platform)) {
        throw new Error('This tool supports macOS and Linux only');
      }

      // Check if we have write permissions
      const homeDir = os.homedir();
      await fs.access(homeDir, fs.constants.W_OK);

      this.spinner.succeed('System requirements met');
    } catch (error) {
      this.spinner.fail(`System check failed: ${error.message}`);
      process.exit(1);
    }
  }

  async gatherConfig() {
    console.log(chalk.blue('\n📝 Configuration Setup'));
    console.log(chalk.gray('💡 Tip: Press Enter to accept the recommended defaults\n'));
    
    const questions = [
      {
        type: 'confirm',
        name: 'installClaude',
        message: '🤖 Install/update Claude CLI?',
        default: true
      },
      {
        type: 'confirm',
        name: 'installVercel',
        message: '🚀 Install/update Vercel CLI?',
        default: true
      },
      {
        type: 'confirm',
        name: 'setupMCP',
        message: '🔗 Set up Vercel MCP integration? (Enables AI deployment commands)',
        default: true
      },
      {
        type: 'input',
        name: 'vercelToken',
        message: '🔑 Vercel API token (leave empty to configure later):',
        when: (answers) => answers.setupMCP,
        validate: (input) => {
          if (input && input.length < 20) {
            return 'Token seems too short. Make sure you copied the full token from vercel.com/account/tokens';
          }
          return true;
        }
      },
      {
        type: 'confirm',
        name: 'scanProjects',
        message: '🔍 Scan and update existing Claude-related projects?',
        default: true
      },
      {
        type: 'input',
        name: 'projectsDir',
        message: '📁 Projects directory to scan:',
        default: path.join(os.homedir(), 'Desktop'),
        when: (answers) => answers.scanProjects,
        validate: (input) => {
          if (!require('fs').existsSync(input)) {
            return `Directory doesn't exist: ${input}`;
          }
          return true;
        }
      }
    ];

    try {
      this.config = await inquirer.prompt(questions);
      
      if (this.config.vercelToken) {
        console.log(chalk.green('✅ Configuration gathered'));
      } else if (this.config.setupMCP) {
        console.log(chalk.yellow('⚠️  Vercel token not provided - MCP setup will require manual configuration'));
        console.log(chalk.cyan('💡 You can add your token later to: ~/.claude-vercel-mcp/.env'));
        console.log(chalk.gray('   Get your token at: https://vercel.com/account/tokens'));
      }
    } catch (error) {
      if (error.name === 'ExitPromptError') {
        console.log(chalk.yellow('\n👋 Setup cancelled by user'));
        process.exit(0);
      }
      throw error;
    }
  }

  async previewChanges() {
    console.log(chalk.blue('\n📋 Preview of Changes:'));
    
    if (this.config.installClaude) {
      console.log(chalk.cyan('  • Install/update @anthropic-ai/claude-code'));
    }
    
    if (this.config.installVercel) {
      console.log(chalk.cyan('  • Install/update vercel CLI'));
    }
    
    if (this.config.setupMCP) {
      console.log(chalk.cyan('  • Clone mcp-vercel repository'));
      console.log(chalk.cyan('  • Configure Claude Desktop MCP integration'));
      console.log(chalk.cyan('  • Set up Vercel API configuration'));
    }
    
    if (this.config.scanProjects) {
      console.log(chalk.cyan(`  • Scan projects in: ${this.config.projectsDir}`));
      console.log(chalk.cyan('  • Update Claude-related dependencies'));
    }
    
    console.log(chalk.gray('\nRun without --dry-run to apply these changes'));
  }

  async createBackup() {
    this.spinner.start('Creating configuration backup...');
    
    try {
      await fs.ensureDir(this.backupDir);
      const timestamp = new Date().toISOString().replace(/[:.]/g, '-');
      const backupPath = path.join(this.backupDir, `backup-${timestamp}`);
      
      await fs.ensureDir(backupPath);
      
      // Backup Claude config if exists
      const claudeConfigDir = path.join(os.homedir(), '.config', 'claude');
      if (await fs.pathExists(claudeConfigDir)) {
        await fs.copy(claudeConfigDir, path.join(backupPath, 'claude-config'));
      }
      
      // Backup Vercel config if exists
      const vercelConfigDir = path.join(os.homedir(), '.vercel');
      if (await fs.pathExists(vercelConfigDir)) {
        await fs.copy(vercelConfigDir, path.join(backupPath, 'vercel-config'));
      }
      
      this.backupPath = backupPath;
      this.spinner.succeed(`Backup created: ${backupPath}`);
    } catch (error) {
      this.spinner.fail(`Backup failed: ${error.message}`);
      throw error;
    }
  }

  async performSetup() {
    const installer = new ClaudeInstaller(this.config, this.spinner);
    const vercelMCP = new VercelMCP(this.config, this.spinner);
    const claudeConfig = new ClaudeConfig(this.config, this.spinner);

    if (this.config.installClaude) {
      await installer.installClaude();
    }

    if (this.config.installVercel) {
      await installer.installVercel();
    }

    if (this.config.setupMCP) {
      await vercelMCP.setup();
      await claudeConfig.configureMCP();
    }

    if (this.config.scanProjects) {
      await installer.updateProjects();
    }
  }

  async verify() {
    this.spinner.start('Verifying installation...');
    
    try {
      const validator = new Validator(this.config);
      const results = await validator.validateSetup();
      
      if (results.success) {
        this.spinner.succeed('Installation verified successfully');
        
        console.log(chalk.green('\n✅ Setup Summary:'));
        results.details.forEach(detail => {
          console.log(chalk.green(`  • ${detail}`));
        });
      } else {
        this.spinner.warn('Installation completed with warnings');
        
        console.log(chalk.yellow('\n⚠️  Warnings:'));
        results.warnings.forEach(warning => {
          console.log(chalk.yellow(`  • ${warning}`));
        });
      }
    } catch (error) {
      this.spinner.fail(`Verification failed: ${error.message}`);
    }
  }

  async rollback() {
    console.log(chalk.yellow('\n🔄 Rolling back to previous configuration...'));
    
    try {
      const backups = await fs.readdir(this.backupDir);
      const latestBackup = backups.sort().reverse()[0];
      
      if (!latestBackup) {
        console.log(chalk.red('No backup found to rollback to'));
        return;
      }
      
      const backupPath = path.join(this.backupDir, latestBackup);
      
      // Restore Claude config
      const claudeBackup = path.join(backupPath, 'claude-config');
      if (await fs.pathExists(claudeBackup)) {
        const claudeConfigDir = path.join(os.homedir(), '.config', 'claude');
        await fs.remove(claudeConfigDir);
        await fs.copy(claudeBackup, claudeConfigDir);
      }
      
      // Restore Vercel config
      const vercelBackup = path.join(backupPath, 'vercel-config');
      if (await fs.pathExists(vercelBackup)) {
        const vercelConfigDir = path.join(os.homedir(), '.vercel');
        await fs.remove(vercelConfigDir);
        await fs.copy(vercelBackup, vercelConfigDir);
      }
      
      console.log(chalk.green('✅ Rollback completed successfully'));
    } catch (error) {
      console.error(chalk.red(`Rollback failed: ${error.message}`));
    }
  }
}

// Run the setup
if (require.main === module) {
  const setup = new ClaudeVercelSetup();
  setup.init().catch(error => {
    console.error(chalk.red(`\n❌ Setup failed: ${error.message}`));
    if (error.stack && process.env.NODE_ENV === 'development') {
      console.error(chalk.gray(error.stack));
    }
    process.exit(1);
  });
}

module.exports = ClaudeVercelSetup;