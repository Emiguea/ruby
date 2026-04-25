# Ruby CLI Demo

A professional Ruby command-line interface (CLI) demonstration built with:

- **Thor** - Subcommand framework with automatic help documentation
- **TTY** - Rich terminal interactions (progress bars, tables, prompts)
- **Pastel** - Beautiful colored output
- **YAML** - Configuration persistence

## Features

### Thor Subcommands
- Automatic help documentation generation
- Subcommand support (e.g., `config show`, `config set`)
- Command aliases and options

### TTY Toolkit
- **Progress Bars** - Animated progress indicators
- **Tables** - Formatted data display (ASCII, Unicode, Markdown)
- **Prompts** - Interactive user input (selection, multi-select, yes/no)

### Pastel Colors
- Full ANSI color support
- Text styling (bold, underline, etc.)
- Background colors

### YAML Configuration
- Persistent configuration storage
- Default values
- Easy to read/write format

## Installation

### From Source
```bash
git clone <repository-url>
cd ruby
bundle install
```

### As a Gem
```bash
rake build
gem install pkg/ruby_cli_demo-0.1.0.gem
```

## Usage

### Basic Commands
```bash
# Show version
ruby_cli_demo version
ruby_cli_demo -v
ruby_cli_demo --version

# Greet someone
ruby_cli_demo greet
ruby_cli_demo greet "John Doe"
ruby_cli_demo greet --loud "John"
ruby_cli_demo greet --no-color "World"
```

### Demo Features
```bash
# Run full feature demonstration
ruby_cli_demo demo

# Show progress bar
ruby_cli_demo progress
ruby_cli_demo progress --steps 50 --speed 0.1

# Display table
ruby_cli_demo list
ruby_cli_demo list --format unicode
ruby_cli_demo list --format markdown

# Interactive prompts
ruby_cli_demo prompt
```

### Configuration Management
```bash
# Show current configuration
ruby_cli_demo config show

# Set a configuration value
ruby_cli_demo config set name "My CLI"
ruby_cli_demo config set color_enabled true
ruby_cli_demo config set log_level debug

# Get a configuration value
ruby_cli_demo config get name

# Delete a configuration key
ruby_cli_demo config delete log_level

# Reset to defaults
ruby_cli_demo config reset
```

### Help
```bash
# Show general help
ruby_cli_demo help

# Show help for a specific command
ruby_cli_demo help greet
ruby_cli_demo help config
ruby_cli_demo help config show
```

## Project Structure
```
ruby/
├── exe/
│   └── ruby_cli_demo      # Executable entry point
├── lib/
│   ├── ruby_cli_demo/
│   │   ├── cli.rb          # Thor CLI main entry with subcommands
│   │   ├── configuration.rb # YAML configuration management
│   │   ├── ui.rb           # TTY + Pastel UI wrapper
│   │   └── version.rb      # Version constant
│   └── ruby_cli_demo.rb    # Main module file
├── .gitignore
├── Gemfile
├── Rakefile
├── README.md
└── ruby_cli_demo.gemspec   # Gem specification
```

## Development

### Adding Dependencies
Edit `ruby_cli_demo.gemspec` to add new dependencies:
```ruby
spec.add_dependency "gem-name", "~> version"
```

### Building the Gem
```bash
rake build          # Build the gem
rake install        # Build and install locally
rake uninstall      # Uninstall the gem
rake clean          # Remove build artifacts
```

### Testing
(Add your test framework and instructions here)

## Configuration

The configuration file is stored at `~/.ruby_cli_demo.yml` (Unix-like) or `%USERPROFILE%\.ruby_cli_demo.yml` (Windows).

Default configuration:
```yaml
name: Ruby CLI Demo
version: 0.1.0
color_enabled: true
log_level: info
default_format: ascii
```

## Dependencies

- **Ruby** >= 2.7.0
- **thor** ~> 1.2 - Subcommand framework
- **tty-progressbar** ~> 0.18 - Progress bars
- **tty-table** ~> 0.12 - Terminal tables
- **tty-prompt** ~> 0.23 - Interactive prompts
- **pastel** ~> 0.8 - Colored output

## License

MIT License. See `LICENSE` file for details.
