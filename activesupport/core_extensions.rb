#!/usr/bin/env ruby
# frozen_string_literal: true

# ActiveSupport Core Extensions - Elegant Ruby Examples
# Following the Rails doctrine: Optimize for programmer happiness and exalt beautiful code
#
# This file demonstrates the most elegant and powerful core extensions
# that ActiveSupport brings to Ruby's built-in classes.

require 'active_support/all'

puts "🌟 ActiveSupport Core Extensions - Elegant Ruby Examples"
puts "=" * 60

# =============================================================================
# STRING EXTENSIONS - The Art of String Manipulation
# =============================================================================

puts "\n📝 STRING EXTENSIONS"
puts "-" * 30

# String inquiry methods - so elegant!
puts "String inquiry magic:"
puts "  'hello'.blank? => #{'hello'.blank?}"
puts "  '   '.blank? => #{'   '.blank?}"
puts "  ''.blank? => #{''.blank?}"
puts "  'hello'.present? => #{'hello'.present?}"

# String transformations that read like poetry
puts "\nString transformations:"
puts "  'hello world'.titleize => #{'hello world'.titleize}"
puts "  'hello_world'.humanize => #{'hello_world'.humanize}"
puts "  'HelloWorld'.underscore => #{'HelloWorld'.underscore}"
puts "  'hello_world'.camelize => #{'hello_world'.camelize}"
puts "  'hello_world'.classify => #{'hello_world'.classify}"
puts "  'hello_world'.tableize => #{'hello_world'.tableize}"

# String parameterization - perfect for URLs and slugs
puts "\nString parameterization:"
puts "  'Hello World!'.parameterize => #{'Hello World!'.parameterize}"
puts "  'Café & Restaurant'.parameterize => #{'Café & Restaurant'.parameterize}"

# String truncation with intelligence
puts "\nString truncation:"
long_text = "This is a very long string that we want to truncate intelligently"
puts "  '#{long_text}'.truncate(30) => #{long_text.truncate(30)}"
puts "  '#{long_text}'.truncate(30, separator: ' ') => #{long_text.truncate(30, separator: ' ')}"

# String squish - removes extra whitespace elegantly
messy_string = "  hello    world   \n  with   spaces  "
puts "\nString squish:"
puts "  '#{messy_string.inspect}'.squish => #{messy_string.squish.inspect}"

# =============================================================================
# ARRAY EXTENSIONS - Collections Made Beautiful
# =============================================================================

puts "\n\n🔢 ARRAY EXTENSIONS"
puts "-" * 30

# Array inquiry methods
puts "Array inquiry:"
puts "  [].blank? => #{[].blank?}"
puts "  [1, 2, 3].present? => #{[1, 2, 3].present?}"

# Array transformations
puts "\nArray transformations:"
puts "  [1, 2, 3].to_sentence => #{[1, 2, 3].to_sentence}"
puts "  [1, 2, 3].to_sentence(last_word_connector: ' and ') => #{[1, 2, 3].to_sentence(last_word_connector: ' and ')}"

# Array grouping and chunking
puts "\nArray grouping:"
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
puts "  #{numbers}.in_groups_of(3) => #{numbers.in_groups_of(3)}"
puts "  #{numbers}.in_groups(3) => #{numbers.in_groups(3)}"

# Array sampling and random selection
puts "\nArray sampling:"
puts "  #{numbers}.sample(3) => #{numbers.sample(3)}"

# Array wrapping - handles both single items and arrays elegantly
puts "\nArray wrapping:"
puts "  Array.wrap(1) => #{Array.wrap(1)}"
puts "  Array.wrap([1, 2, 3]) => #{Array.wrap([1, 2, 3])}"
puts "  Array.wrap(nil) => #{Array.wrap(nil)}"

# =============================================================================
# HASH EXTENSIONS - Key-Value Poetry
# =============================================================================

puts "\n\n🗝️ HASH EXTENSIONS"
puts "-" * 30

# Hash inquiry methods
puts "Hash inquiry:"
puts "  {}.blank? => #{({}).blank?}"
puts "  {a: 1}.present? => #{({a: 1}).present?}"

# Hash transformations
puts "\nHash transformations:"
hash = { name: 'John', age: 30, city: 'New York' }
puts "  #{hash}.stringify_keys => #{hash.stringify_keys}"
puts "  #{hash}.symbolize_keys => #{hash.symbolize_keys}"

# Hash deep transformations
nested_hash = { user: { name: 'John', details: { age: 30 } } }
puts "\nDeep transformations:"
puts "  #{nested_hash}.deep_stringify_keys => #{nested_hash.deep_stringify_keys}"

# Hash merging with intelligence
puts "\nHash merging:"
hash1 = { a: 1, b: 2 }
hash2 = { b: 3, c: 4 }
puts "  #{hash1}.deep_merge(#{hash2}) => #{hash1.deep_merge(hash2)}"

# Hash slicing - extract only what you need
puts "\nHash slicing:"
puts "  #{hash}.slice(:name, :age) => #{hash.slice(:name, :age)}"
puts "  #{hash}.except(:age) => #{hash.except(:age)}"

# Hash compacting - remove nil values elegantly
puts "\nHash compacting:"
hash_with_nils = { a: 1, b: nil, c: 3, d: nil }
puts "  #{hash_with_nils}.compact => #{hash_with_nils.compact}"

# =============================================================================
# NUMERIC EXTENSIONS - Mathematical Elegance
# =============================================================================

puts "\n\n🔢 NUMERIC EXTENSIONS"
puts "-" * 30

# Numeric inquiry methods
puts "Numeric inquiry:"
puts "  0.zero? => #{0.zero?}"
puts "  5.positive? => #{5.positive?}"
puts "  -3.negative? => #{-3.negative?}"

# Numeric transformations
puts "\nNumeric transformations:"
puts "  1234.to_s(:human) => #{1234.to_s(:human)}"
puts "  1234567.to_s(:human) => #{1234567.to_s(:human)}"

# Numeric formatting
puts "\nNumeric formatting:"
puts "  1234.to_s(:delimited) => #{1234.to_s(:delimited)}"
puts "  1234567.to_s(:delimited) => #{1234567.to_s(:delimited)}"

# Numeric rounding
puts "\nNumeric rounding:"
puts "  3.14159.round(2) => #{3.14159.round(2)}"

# =============================================================================
# OBJECT EXTENSIONS - The Foundation of Everything
# =============================================================================

puts "\n\n🎯 OBJECT EXTENSIONS"
puts "-" * 30

# Object inquiry methods
puts "Object inquiry:"
puts "  nil.blank? => #{nil.blank?}"
puts "  false.blank? => #{false.blank?}"
puts "  'hello'.present? => #{'hello'.present?}"

# Object presence - the elegant way to handle nil
puts "\nObject presence:"
puts "  nil.presence => #{nil.presence.inspect}"
puts "  'hello'.presence => #{'hello'.presence.inspect}"
puts "  ''.presence => #{''.presence.inspect}"

# Object in? - elegant membership testing
puts "\nObject membership:"
puts "  'hello'.in?(['hello', 'world']) => #{'hello'.in?(['hello', 'world'])}"
puts "  'test'.in?('hello world') => #{'test'.in?('hello world')}"

# Object try - safe method calling
puts "\nObject try:"
puts "  nil.try(:upcase) => #{nil.try(:upcase).inspect}"
puts "  'hello'.try(:upcase) => #{'hello'.try(:upcase)}"

# =============================================================================
# ELEGANT PATTERNS - Combining Extensions
# =============================================================================

puts "\n\n✨ ELEGANT PATTERNS"
puts "-" * 30

# Pattern 1: Safe navigation with presence
def find_user_name(user_id)
  user = find_user(user_id)
  user&.name&.presence || 'Anonymous'
end

def find_user(id)
  # Simulate user lookup
  return nil if id.nil?
  { name: 'John Doe', email: 'john@example.com' } if id == 1
end

puts "Safe navigation pattern:"
puts "  find_user_name(1) => #{find_user_name(1)}"
puts "  find_user_name(nil) => #{find_user_name(nil)}"
puts "  find_user_name(999) => #{find_user_name(999)}"

# Pattern 2: Elegant data transformation pipeline
def process_user_data(raw_data)
  raw_data
    .deep_symbolize_keys
    .slice(:name, :email, :age)
    .compact
    .transform_values(&:strip)
    .reject { |_, v| v.blank? }
end

raw_data = {
  'name' => '  John Doe  ',
  'email' => 'john@example.com',
  'age' => 30,
  'password' => 'secret',
  'notes' => ''
}

puts "\nData transformation pipeline:"
puts "  Input: #{raw_data}"
puts "  Output: #{process_user_data(raw_data)}"

# Pattern 3: Elegant collection processing
def process_articles(articles)
  articles
    .reject(&:blank?)
    .map(&:strip)
    .uniq
    .sort
    .group_by { |title| title.first.upcase }
    .transform_values(&:count)
end

articles = ['Ruby on Rails', 'ActiveSupport', '', 'Ruby on Rails', '  JavaScript  ', 'ActiveSupport', nil]
puts "\nCollection processing:"
puts "  Input: #{articles}"
puts "  Output: #{process_articles(articles)}"

puts "\n\n🎉 ActiveSupport Core Extensions - Where Elegance Meets Power!"
puts "These extensions make Ruby code more readable, expressive, and joyful to write."