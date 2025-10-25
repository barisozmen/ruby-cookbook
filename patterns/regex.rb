#!/usr/bin/env ruby

# Regular expressions in Ruby

puts "=== BASIC MATCHING ==="

text = "Hello World"
puts "Match 'Hello': #{text.match?(/Hello/)}"
puts "Match 'hello': #{text.match?(/hello/)}"
puts "Match 'hello' (case insensitive): #{text.match?(/hello/i)}"

puts "\n=== MATCH DATA ==="

match = "My number is 12345".match(/\d+/)
if match
  puts "Found: #{match[0]}"
  puts "Position: #{match.begin(0)}"
end

puts "\n=== CAPTURE GROUPS ==="

email = "user@example.com"
match = email.match(/(\w+)@(\w+)\.(\w+)/)
if match
  puts "Username: #{match[1]}"
  puts "Domain: #{match[2]}"
  puts "TLD: #{match[3]}"
end

puts "\n=== NAMED CAPTURES ==="

date = "2024-01-15"
match = date.match(/(?<year>\d{4})-(?<month>\d{2})-(?<day>\d{2})/)
if match
  puts "Year: #{match[:year]}"
  puts "Month: #{match[:month]}"
  puts "Day: #{match[:day]}"
end

puts "\n=== SCAN ==="

text = "The numbers are 1, 2, 3, 4, 5"
numbers = text.scan(/\d+/)
puts "Numbers: #{numbers.inspect}"

puts "\n=== GSUB ==="

text = "Hello World"
puts text.gsub(/o/, 'O')
puts text.gsub(/\w+/) { |word| word.capitalize }

puts "\n=== SPLIT ==="

csv = "apple,banana,cherry"
puts csv.split(/,/).inspect

puts "\n=== COMMON PATTERNS ==="

# Email
puts "Email valid: #{'test@example.com'.match?(/\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i)}"

# URL
puts "URL valid: #{'https://example.com'.match?(/\Ahttps?:\/\/\S+\z/)}"

# Phone
puts "Phone valid: #{'555-123-4567'.match?(/\d{3}-\d{3}-\d{4}/)}"

# Zip code
puts "Zip valid: #{'12345'.match?(/\A\d{5}\z/)}"
