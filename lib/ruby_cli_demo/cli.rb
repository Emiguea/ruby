# frozen_string_literal: true

require "thor"
require_relative "ui"
require_relative "configuration"

module RubyCliDemo
  class CLI < Thor
    include Thor::Actions

    def self.exit_on_failure?
      true
    end

    desc "version", "Show version information"
    map ["-v", "--version"] => :version
    def version
      ui = UI.new
      ui.say_success("Ruby CLI Demo v#{VERSION}")
    end

    desc "greet [NAME]", "Greet someone with a friendly message"
    option :color, type: :boolean, default: true, desc: "Enable colored output"
    option :loud, type: :boolean, default: false, desc: "Make the greeting loud (uppercase)"
    def greet(name = "World")
      ui = UI.new(enable_color: options[:color])
      message = "Hello, #{name}!"
      message = message.upcase if options[:loud]
      ui.say_info(message)
    end

    desc "list", "Display a table of sample data"
    option :format, type: :string, default: "ascii", desc: "Table format (ascii, unicode, markdown)"
    def list
      ui = UI.new
      data = [
        ["ID", "Name", "Status", "Progress"],
        ["1", "Project Alpha", ui.pastel.green("Active"), "75%"],
        ["2", "Project Beta", ui.pastel.yellow("Pending"), "30%"],
        ["3", "Project Gamma", ui.pastel.red("Completed"), "100%"],
        ["4", "Project Delta", ui.pastel.green("Active"), "50%"]
      ]
      ui.say_table(data, format: options[:format].to_sym)
    end

    desc "progress", "Demonstrate the progress bar functionality"
    option :steps, type: :numeric, default: 100, desc: "Number of steps in progress bar"
    option :speed, type: :numeric, default: 0.05, desc: "Delay between steps in seconds"
    def progress
      ui = UI.new
      ui.say_info("Starting progress demonstration...")
      ui.show_progress(title: "Processing", total: options[:steps]) do |bar|
        options[:steps].times do
          sleep(options[:speed])
          bar.advance
        end
      end
      ui.say_success("Progress completed!")
    end

    desc "prompt", "Demonstrate interactive prompts"
    def prompt
      ui = UI.new
      ui.say_header("Interactive Prompt Demo")
      
      name = ui.ask("What's your name?", default: "Guest")
      ui.say_info("Hello, #{name}!")
      
      color = ui.select("Choose your favorite color:", ["Red", "Green", "Blue", "Yellow"])
      ui.say_info("Nice choice! #{color} is a great color.")
      
      hobbies = ui.multi_select("What are your hobbies?", [
        "Reading", "Gaming", "Sports", "Music", "Cooking", "Travel"
      ])
      ui.say_info("Great hobbies: #{hobbies.join(', ')}")
      
      confirm = ui.yes?("Did you enjoy this demo?")
      if confirm
        ui.say_success("Thank you! We're glad you liked it.")
      else
        ui.say_warning("We'll try to make it better next time.")
      end
    end

    desc "config", "Manage application configuration"
    subcommand "config", ConfigCommands

    desc "demo", "Run a full demonstration of all features"
    def demo
      ui = UI.new
      
      ui.say_header("Ruby CLI Demo - Full Feature Tour")
      ui.say_info("Welcome to the Ruby CLI Demo!")
      ui.say_info("This demonstrates Thor, TTY, Pastel, and YAML configuration.")
      puts
      
      ui.say_subheader("1. Progress Bar")
      ui.show_progress(title: "Downloading", total: 50) do |bar|
        50.times { sleep(0.02); bar.advance }
      end
      puts
      
      ui.say_subheader("2. Table Display")
      data = [
        ["Feature", "Library", "Status"],
        ["Subcommands", "Thor", ui.pastel.green("✓")],
        ["Progress Bar", "TTY::ProgressBar", ui.pastel.green("✓")],
        ["Tables", "TTY::Table", ui.pastel.green("✓")],
        ["Prompts", "TTY::Prompt", ui.pastel.green("✓")],
        ["Colors", "Pastel", ui.pastel.green("✓")],
        ["Config", "YAML", ui.pastel.green("✓")]
      ]
      ui.say_table(data)
      puts
      
      ui.say_subheader("3. Color Output")
      ui.say("This is " + ui.pastel.red("red") + " text")
      ui.say("This is " + ui.pastel.green("green") + " text")
      ui.say("This is " + ui.pastel.blue("blue") + " text")
      ui.say("This is " + ui.pastel.yellow("yellow") + " text")
      ui.say("This is " + ui.pastel.bold("bold") + " text")
      ui.say("This is " + ui.pastel.underline("underlined") + " text")
      ui.say("This is " + ui.pastel.bold.blue.on_yellow("styled") + " text")
      puts
      
      ui.say_success("Demo completed successfully!")
      ui.say_info("Try other commands like:")
      ui.say("  ruby_cli_demo help    - Show all commands")
      ui.say("  ruby_cli_demo prompt  - Interactive prompts")
      ui.say("  ruby_cli_demo config  - Manage configuration")
    end

    default_task :demo

    no_commands do
      def say(message = "")
        puts message
      end
    end
  end

  class ConfigCommands < Thor
    desc "show", "Display current configuration"
    def show
      config = Configuration.new
      ui = UI.new
      
      ui.say_header("Current Configuration")
      if config.exist?
        data = [["Key", "Value"]]
        config.to_h.each do |key, value|
          data << [key.to_s, value.to_s]
        end
        ui.say_table(data)
        ui.say_info("Config file: #{config.config_path}")
      else
        ui.say_warning("No configuration file found.")
        ui.say_info("Run 'ruby_cli_demo config set <key> <value>' to create one.")
      end
    end

    desc "set KEY VALUE", "Set a configuration value"
    def set(key, value)
      config = Configuration.new
      ui = UI.new
      
      config.set(key, value)
      ui.say_success("Set #{key} = #{value}")
    end

    desc "get KEY", "Get a configuration value"
    def get(key)
      config = Configuration.new
      ui = UI.new
      
      value = config.get(key)
      if value
        ui.say_info("#{key} = #{value}")
      else
        ui.say_warning("Key '#{key}' not found.")
      end
    end

    desc "delete KEY", "Delete a configuration key"
    def delete(key)
      config = Configuration.new
      ui = UI.new
      
      if config.delete(key)
        ui.say_success("Deleted key: #{key}")
      else
        ui.say_warning("Key '#{key}' not found.")
      end
    end

    desc "reset", "Reset all configuration to defaults"
    def reset
      config = Configuration.new
      ui = UI.new
      
      config.reset
      ui.say_success("Configuration reset to defaults.")
    end
  end
end
