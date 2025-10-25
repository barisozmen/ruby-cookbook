#!/usr/bin/env ruby

# Error handling patterns in Ruby

puts "=== BASIC BEGIN/RESCUE ==="

begin
  result = 10 / 0
rescue ZeroDivisionError => e
  puts "Error: #{e.message}"
end

puts "\n=== MULTIPLE RESCUE CLAUSES ==="

begin
  # Some operation
  raise ArgumentError, "Invalid argument"
rescue ZeroDivisionError => e
  puts "Division error: #{e.message}"
rescue ArgumentError => e
  puts "Argument error: #{e.message}"
rescue StandardError => e
  puts "Standard error: #{e.message}"
end

puts "\n=== RESCUE WITH ELSE ==="

begin
  result = 10 / 2
  puts "Result: #{result}"
rescue ZeroDivisionError
  puts "Cannot divide by zero"
else
  puts "Division successful!"
end

puts "\n=== ENSURE ==="

begin
  file = File.open('test.txt', 'w')
  file.write('Hello')
  # raise "Something went wrong"
rescue => e
  puts "Error: #{e.message}"
ensure
  file.close if file
  puts "File closed"
end

File.delete('test.txt') if File.exist?('test.txt')

puts "\n=== INLINE RESCUE ==="

result = Integer("not a number") rescue 0
puts "Result: #{result}"

value = nil
safe_value = value || "default" rescue "fallback"
puts "Safe value: #{safe_value}"

puts "\n=== RETRY ==="

attempts = 0
begin
  attempts += 1
  puts "Attempt #{attempts}"
  raise "Error" if attempts < 3
  puts "Success!"
rescue
  retry if attempts < 3
  puts "Failed after 3 attempts"
end

puts "\n=== RAISE CUSTOM ERRORS ==="

class ValidationError < StandardError; end

def validate_age(age)
  raise ValidationError, "Age must be positive" if age < 0
  raise ValidationError, "Age must be realistic" if age > 150
  "Valid age: #{age}"
end

begin
  puts validate_age(25)
  puts validate_age(-5)
rescue ValidationError => e
  puts "Validation failed: #{e.message}"
end

puts "\n=== CUSTOM ERROR CLASSES ==="

class APIError < StandardError
  attr_reader :status_code

  def initialize(message, status_code)
    super(message)
    @status_code = status_code
  end
end

begin
  raise APIError.new("Not found", 404)
rescue APIError => e
  puts "API Error (#{e.status_code}): #{e.message}"
end

puts "\n=== THROW/CATCH ==="

catch(:done) do
  (1..10).each do |i|
    puts "Processing #{i}"
    throw :done if i == 5
  end
  puts "This won't print"
end
puts "Done!"

puts "\n=== SAFE NAVIGATION ==="

user = { name: "Alice" }
puts "Name: #{user[:name]&.upcase || 'N/A'}"
puts "Age: #{user[:age]&.to_s || 'N/A'}"
