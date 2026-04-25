# frozen_string_literal: true

require "bundler/gem_tasks"

task default: :build

desc "Build the gem"
task :build do
  sh "gem build ruby_cli_demo.gemspec"
end

desc "Install the gem locally"
task :install => :build do
  sh "gem install ruby_cli_demo-#{RubyCliDemo::VERSION}.gem"
end

desc "Uninstall the gem"
task :uninstall do
  sh "gem uninstall ruby_cli_demo -x"
end

desc "Clean build artifacts"
task :clean do
  rm_f Dir["*.gem"]
  rm_rf "pkg"
end
