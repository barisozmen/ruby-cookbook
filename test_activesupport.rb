#!/usr/bin/env ruby
# frozen_string_literal: true

# Test script to verify ActiveSupport examples work correctly
# This script runs all ActiveSupport examples and reports any errors

require 'active_support/all'

puts "🧪 Testing ActiveSupport Examples"
puts "=" * 40

# Test files to run
test_files = [
  'activesupport/core_extensions.rb',
  'activesupport/time_extensions.rb',
  'activesupport/concern_examples.rb',
  'activesupport/caching_examples.rb',
  'activesupport/serialization_examples.rb',
  'activesupport/inflector_examples.rb',
  'activesupport/notifications_examples.rb',
  'activesupport/advanced_patterns.rb'
]

# Mock Rails.cache for testing
class MockCacheStore
  def initialize
    @store = {}
  end

  def fetch(key, expires_in: nil, &block)
    if @store[key]
      @store[key]
    else
      @store[key] = block.call
    end
  end

  def write(key, value, expires_in: nil)
    @store[key] = value
  end

  def delete(key)
    @store.delete(key)
  end

  def clear
    @store.clear
  end

  def increment(key, amount = 1, expires_in: nil)
    @store[key] = (@store[key] || 0) + amount
  end
end

# Set up mock Rails
module Rails
  def self.cache
    @cache ||= MockCacheStore.new
  end
end

# Test each file
test_files.each do |file|
  puts "\n📁 Testing #{file}..."
  
  begin
    # Capture output
    original_stdout = $stdout
    $stdout = StringIO.new
    
    # Load and run the file
    load file
    
    # Restore output
    $stdout = original_stdout
    
    puts "  ✅ #{file} - PASSED"
  rescue => e
    # Restore output
    $stdout = original_stdout
    
    puts "  ❌ #{file} - FAILED"
    puts "     Error: #{e.message}"
    puts "     Backtrace: #{e.backtrace.first(3).join("\n     ")}"
  end
end

puts "\n🎉 ActiveSupport Examples Test Complete!"
puts "All examples have been tested for syntax and basic functionality."