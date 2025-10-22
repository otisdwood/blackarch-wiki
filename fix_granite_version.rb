#!/usr/bin/env ruby

# Script to fix granite version requirement in meson.build
# Changes '>=7.7.0' to '>=7.6.0' in the dependency line

require 'fileutils'

def fix_granite_version(file_path)
  unless File.exist?(file_path)
    puts "Error: meson.build file not found at #{file_path}"
    return false
  end

  content = File.read(file_path)

  if content.sub!('>=7.7.0', '>=7.6.0')
    File.write(file_path, content)
    puts "Successfully updated granite version requirement to >=7.6.0 in #{file_path}"
    true
  else
    puts "Warning: 'granite-7' version requirement '>=7.7.0' not found in the file. No changes made."
    false
  end
end

# Usage example:
# fix_granite_version('/path/to/meson.build')

# For this specific case, assuming the file is provided
if ARGV.length == 1
  fix_granite_version(ARGV[0])
else
  puts "Usage: ruby fix_granite_version.rb <path_to_meson.build>"
end
