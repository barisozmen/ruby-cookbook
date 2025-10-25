#!/usr/bin/env ruby

# Control flow structures in Ruby

puts "=== IF/ELSE ==="

age = 25

if age >= 18
  puts "You are an adult"
else
  puts "You are a minor"
end

# One-line if
puts "Adult" if age >= 18

# Unless (opposite of if)
unless age < 18
  puts "Not a minor"
end

# If/elsif/else
score = 85

if score >= 90
  puts "Grade: A"
elsif score >= 80
  puts "Grade: B"
elsif score >= 70
  puts "Grade: C"
else
  puts "Grade: F"
end

# Ternary operator
status = age >= 18 ? "adult" : "minor"
puts "Status: #{status}"

# Case/when statements
puts "\n=== CASE/WHEN ==="

day = "Monday"

case day
when "Monday", "Tuesday", "Wednesday", "Thursday", "Friday"
  puts "Weekday"
when "Saturday", "Sunday"
  puts "Weekend"
else
  puts "Invalid day"
end

# Case with ranges
grade = 85

result = case grade
when 90..100
  "A"
when 80..89
  "B"
when 70..79
  "C"
when 60..69
  "D"
else
  "F"
end
puts "Grade: #{result}"

# Case with regex
input = "hello@example.com"

case input
when /\A\d+\z/
  puts "Number"
when /\A[a-z]+@[a-z]+\.[a-z]+\z/
  puts "Email"
else
  puts "Something else"
end

# While loops
puts "\n=== WHILE LOOPS ==="

counter = 0
while counter < 5
  print "#{counter} "
  counter += 1
end
puts

# Until (opposite of while)
counter = 0
until counter >= 5
  print "#{counter} "
  counter += 1
end
puts

# Loop with break
puts "\n=== LOOP WITH BREAK ==="
counter = 0
loop do
  print "#{counter} "
  counter += 1
  break if counter >= 5
end
puts

# For loops
puts "\n=== FOR LOOPS ==="

for i in 1..5
  print "#{i} "
end
puts

# Each (more idiomatic)
(1..5).each do |i|
  print "#{i} "
end
puts

# Times
5.times do |i|
  print "#{i} "
end
puts

# Next (continue)
puts "\n=== NEXT (CONTINUE) ==="
(1..10).each do |i|
  next if i.even?  # Skip even numbers
  print "#{i} "
end
puts

# Redo
puts "\n=== REDO ==="
counter = 0
(1..3).each do |i|
  counter += 1
  print "#{i}:#{counter} "
  redo if counter < 2 && i == 1
end
puts

# Retry (in rescue blocks)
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

# Return
puts "\n=== RETURN ==="

def check_age(age)
  return "Too young" if age < 0
  return "Minor" if age < 18
  return "Adult" if age < 65
  "Senior"
end

puts check_age(25)
puts check_age(70)

# Multiple conditions with && and ||
puts "\n=== LOGICAL OPERATORS ==="

temperature = 25
sunny = true

if temperature > 20 && sunny
  puts "Perfect beach weather!"
end

raining = false
windy = true

if raining || windy
  puts "Take a jacket"
end

# Short-circuit evaluation
puts "\n=== SHORT-CIRCUIT ==="

# && returns first falsy value or last value
result = nil && "Hello"
puts "nil && 'Hello': #{result.inspect}"

result = "Hello" && "World"
puts "'Hello' && 'World': #{result}"

# || returns first truthy value or last value
result = nil || "Default"
puts "nil || 'Default': #{result}"

result = "Value" || "Default"
puts "'Value' || 'Default': #{result}"

# Safe navigation operator
puts "\n=== SAFE NAVIGATION ==="

user = { name: "Alice" }
puts "User name: #{user[:name]}"
puts "User age (nil): #{user[:age]&.to_s || 'N/A'}"

# Nil coalescing
age = nil
puts "Age or default: #{age || 18}"

# Pattern matching (Ruby 2.7+)
puts "\n=== PATTERN MATCHING ==="

def describe_point(point)
  case point
  in [0, 0]
    "Origin"
  in [0, y]
    "On Y-axis at #{y}"
  in [x, 0]
    "On X-axis at #{x}"
  in [x, y] if x == y
    "Diagonal at #{x}"
  in [x, y]
    "Point at (#{x}, #{y})"
  end
end

puts describe_point([0, 0])
puts describe_point([0, 5])
puts describe_point([3, 3])
puts describe_point([2, 4])

# Pattern matching with hashes
def greet_person(person)
  case person
  in { name:, age: } if age >= 18
    "Hello adult #{name}!"
  in { name:, age: }
    "Hello young #{name}!"
  in { name: }
    "Hello #{name}!"
  else
    "Hello stranger!"
  end
end

puts greet_person({ name: "Alice", age: 30 })
puts greet_person({ name: "Bob", age: 15 })

# Guard clauses
puts "\n=== GUARD CLAUSES ==="

def process_user(user)
  return "No user" unless user
  return "No name" unless user[:name]
  return "No email" unless user[:email]

  "Processing #{user[:name]}"
end

puts process_user(nil)
puts process_user({ name: "Alice" })
puts process_user({ name: "Alice", email: "alice@example.com" })

# Modifier if/unless
puts "\n=== MODIFIER IF/UNLESS ==="

score = 95
puts "Excellent!" if score >= 90
puts "Not failing" unless score < 60

# Statement modifiers with loops
puts "Numbers: #{(1..10).select { |n| n.even? }.join(', ')}"

# BEGIN and END blocks
puts "\n=== BEGIN/END ==="

BEGIN {
  puts "This runs at program start"
}

END {
  puts "This runs at program end"
}

# Inline rescue
puts "\n=== INLINE RESCUE ==="

result = Integer("not a number") rescue 0
puts "Parsed with rescue: #{result}"

# Throwing and catching
puts "\n=== THROW/CATCH ==="

catch(:done) do
  (1..10).each do |i|
    puts "Processing #{i}"
    throw :done if i == 5
  end
  puts "This won't print"
end
puts "Caught!"
