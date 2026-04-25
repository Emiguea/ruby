# frozen_string_literal: true

require_relative "lib/ruby_cli_demo/version"

Gem::Specification.new do |spec|
  spec.name          = "ruby_cli_demo"
  spec.version       = RubyCliDemo::VERSION
  spec.authors       = ["Demo Author"]
  spec.email         = ["demo@example.com"]

  spec.summary       = "A professional Ruby CLI demo using Thor, TTY, and Pastel"
  spec.description   = "A demonstration of building professional Ruby CLI applications with Thor for subcommands, TTY for rich interactions, Pastel for colored output, and YAML for configuration persistence."
  spec.homepage      = "https://example.com"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = spec.homepage

  spec.files         = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      (f == __FILE__) || f.match(%r{\A(?:(?:bin|test|spec|features)/|\.(?:git|travis|circleci)|appveyor)})
    end
  end
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "thor", "~> 1.2"
  spec.add_dependency "tty-progressbar", "~> 0.18"
  spec.add_dependency "tty-table", "~> 0.12"
  spec.add_dependency "tty-prompt", "~> 0.23"
  spec.add_dependency "pastel", "~> 0.8"

  spec.add_development_dependency "bundler", "~> 2.0"
  spec.add_development_dependency "rake", "~> 13.0"
end
