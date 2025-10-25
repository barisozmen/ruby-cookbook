#!/usr/bin/env ruby

# String manipulation and operations in Ruby

puts "=== STRING BASICS ==="

# String creation
str1 = "Hello, World!"
str2 = 'Single quotes'
str3 = String.new("Using String.new")

puts str1
puts str2
puts str3

# String interpolation (only works with double quotes)
name = "Alice"
age = 30
puts "\n=== STRING INTERPOLATION ==="
puts "My name is #{name} and I am #{age} years old"
puts 'This #{name} will not interpolate' # Single quotes don't interpolate

# String concatenation
puts "\n=== STRING CONCATENATION ==="
first = "Hello"
last = "World"
puts first + " " + last
puts first << " " << last  # Modifies first string
puts [first, last].join(" ")

# String methods
puts "\n=== STRING METHODS ==="
text = "  Ruby Programming  "
puts "Original: '#{text}'"
puts "Uppercase: #{text.upcase}"
puts "Lowercase: #{text.downcase}"
puts "Capitalize: #{text.capitalize}"
puts "Strip: '#{text.strip}'"
puts "Length: #{text.length}"
puts "Reverse: #{text.reverse}"

# String searching
puts "\n=== STRING SEARCHING ==="
sentence = "The quick brown fox jumps over the lazy dog"
puts "Contains 'fox': #{sentence.include?('fox')}"
puts "Index of 'fox': #{sentence.index('fox')}"
puts "Starts with 'The': #{sentence.start_with?('The')}"
puts "Ends with 'dog': #{sentence.end_with?('dog')}"

# String splitting
puts "\n=== STRING SPLITTING ==="
csv = "apple,banana,cherry,date"
fruits = csv.split(',')
puts "Split by comma: #{fruits.inspect}"

words = sentence.split(' ')
puts "Split by space: #{words.inspect}"
puts "First 3 words: #{words.take(3).join(' ')}"

# String substitution
puts "\n=== STRING SUBSTITUTION ==="
text = "Hello World"
puts "Replace 'World' with 'Ruby': #{text.sub('World', 'Ruby')}"
puts "Original unchanged: #{text}"

text2 = "one two one three one"
puts "Replace all 'one' with '1': #{text2.gsub('one', '1')}"

# String slicing
puts "\n=== STRING SLICING ==="
alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
puts "First character: #{alphabet[0]}"
puts "Last character: #{alphabet[-1]}"
puts "Characters 0-4: #{alphabet[0..4]}"
puts "Characters 5-9: #{alphabet[5...10]}"  # Exclusive range

# Multiline strings
puts "\n=== MULTILINE STRINGS ==="
multiline = <<~HEREDOC
  This is a multiline string
  It preserves line breaks
  And can contain #{name}'s variables
HEREDOC
puts multiline

# String encoding
puts "\n=== STRING ENCODING ==="
puts "Encoding: #{str1.encoding}"
puts "Byte size: #{str1.bytesize}"

# String checking
puts "\n=== STRING CHECKING ==="
puts "Empty string: #{''.empty?}"
puts "Nil or empty: #{(nil || '').to_s.empty?}"

number_str = "12345"
puts "'#{number_str}' is numeric: #{number_str.match?(/^\d+$/)}"

# String formatting
puts "\n=== STRING FORMATTING ==="
price = 19.99
puts "Price: $%.2f" % price
puts "Padded: '%10s'" % "Ruby"
puts "Left-aligned: '%-10s'" % "Ruby"
puts "Center: '%10s'" % "Ruby".center(10)

# String to array
puts "\n=== STRING TO ARRAY ==="
puts "Characters: #{text.chars.inspect}"
puts "Bytes: #{text.bytes.inspect}"
puts "Lines: #{multiline.lines.inspect}"

# Common string patterns
puts "\n=== COMMON PATTERNS ==="

# Removing whitespace
messy = "  too   many    spaces  "
puts "Clean spaces: '#{messy.split.join(' ')}'"

# Titlecase
title = "the ruby programming language"
puts "Titlecase: #{title.split.map(&:capitalize).join(' ')}"

# URL slugify
text = "This is a Blog Post Title!"
slug = text.downcase.strip.gsub(/[^\w\s-]/, '').gsub(/[\s-]+/, '-')
puts "Slug: #{slug}"

# Truncate with ellipsis
long_text = "This is a very long text that needs to be truncated"
max_length = 20
truncated = long_text.length > max_length ? long_text[0...max_length] + "..." : long_text
puts "Truncated: #{truncated}"
