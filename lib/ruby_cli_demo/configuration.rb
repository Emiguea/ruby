# frozen_string_literal: true

require "yaml"
require "fileutils"

module RubyCliDemo
  class Configuration
    DEFAULT_CONFIG = {
      "name" => "Ruby CLI Demo",
      "version" => RubyCliDemo::VERSION,
      "color_enabled" => true,
      "log_level" => "info",
      "default_format" => "ascii"
    }.freeze

    attr_reader :config_path

    def initialize(config_path = nil)
      @config_path = config_path || default_config_path
      @config = load_config
    end

    def default_config_path
      home = ENV["HOME"] || ENV["USERPROFILE"]
      File.join(home, ".ruby_cli_demo.yml")
    end

    def load_config
      if File.exist?(@config_path)
        YAML.load_file(@config_path) || {}
      else
        DEFAULT_CONFIG.dup
      end
    rescue Psych::SyntaxError => e
      warn "Warning: Invalid YAML in config file: #{e.message}"
      DEFAULT_CONFIG.dup
    end

    def save
      FileUtils.mkdir_p(File.dirname(@config_path))
      File.write(@config_path, @config.to_yaml)
      true
    end

    def get(key)
      @config[key.to_s]
    end

    def set(key, value)
      @config[key.to_s] = parse_value(value)
      save
    end

    def delete(key)
      result = @config.delete(key.to_s)
      save if result
      result
    end

    def reset
      @config = DEFAULT_CONFIG.dup
      save
    end

    def exist?
      File.exist?(@config_path)
    end

    def to_h
      @config.dup
    end

    def keys
      @config.keys
    end

    def values
      @config.values
    end

    private

    def parse_value(value)
      case value.downcase
      when "true"
        true
      when "false"
        false
      when "nil", "null"
        nil
      else
        if value =~ /\A\d+\z/
          value.to_i
        elsif value =~ /\A\d+\.\d+\z/
          value.to_f
        else
          value
        end
      end
    end
  end
end
