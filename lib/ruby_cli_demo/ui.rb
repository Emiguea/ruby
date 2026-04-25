# frozen_string_literal: true

require "pastel"
require "tty-progressbar"
require "tty-table"
require "tty-prompt"

module RubyCliDemo
  class UI
    attr_reader :pastel, :prompt

    @@instances = {}

    def self.instance(enable_color: true)
      key = enable_color ? :color : :no_color
      @@instances[key] ||= new(enable_color: enable_color)
    end

    def self.reset!
      @@instances = {}
    end

    def initialize(enable_color: true)
      @pastel = Pastel.new(enabled: enable_color)
      @prompt = TTY::Prompt.new
    end

    def say(message = "")
      puts message
    end

    def say_header(text)
      puts @pastel.bold.blue("=" * 60)
      puts @pastel.bold.blue("  #{text}")
      puts @pastel.bold.blue("=" * 60)
    end

    def say_subheader(text)
      puts @pastel.bold.green("-- #{text} --")
    end

    def say_success(message)
      puts @pastel.green.bold("✓ SUCCESS: ") + message
    end

    def say_error(message)
      puts @pastel.red.bold("✗ ERROR: ") + message
    end

    def say_warning(message)
      puts @pastel.yellow.bold("⚠ WARNING: ") + message
    end

    def say_info(message)
      puts @pastel.cyan("ℹ INFO: ") + message
    end

    def show_progress(title: "Progress", total: 100, &block)
      bar = TTY::ProgressBar.new(
        "#{title} [:bar] :percent :elapsed",
        total: total,
        width: 40,
        complete: @pastel.green("="),
        incomplete: @pastel.dark("-"),
        head: @pastel.green(">")
      )
      
      if block_given?
        yield bar
      else
        bar
      end
    end

    VALID_TABLE_FORMATS = [:ascii, :unicode, :markdown].freeze

    def say_table(rows, format: :ascii)
      format = format.to_sym if format.is_a?(String)
      
      unless VALID_TABLE_FORMATS.include?(format)
        format = :ascii
      end
      
      table = TTY::Table.new(rows: rows)
      
      border_style = case format
      when :unicode
        :unicode
      when :markdown
        :markdown
      else
        :ascii
      end
      
      puts table.render(border_style) do |renderer|
        renderer.border.separator = :each_row
        renderer.padding = [0, 1]
      end
    end

    def ask(question, default: nil)
      @prompt.ask(question, default: default)
    end

    def select(question, choices)
      @prompt.select(question, choices)
    end

    def multi_select(question, choices)
      @prompt.multi_select(question, choices)
    end

    def yes?(question)
      @prompt.yes?(question)
    end

    def no?(question)
      @prompt.no?(question)
    end

    def mask(question)
      @prompt.mask(question)
    end

    def slider(question, min: 0, max: 100, step: 1)
      @prompt.slider(question, min: min, max: max, step: step)
    end
  end
end
