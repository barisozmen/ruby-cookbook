#!/usr/bin/env ruby

# Lambda functions in Ruby

puts "=== BASIC LAMBDAS ==="

# Lambda syntax
my_lambda = lambda { |x| x * 2 }
puts "Lambda result: #{my_lambda.call(5)}"

# Stabby lambda syntax
my_stabby = ->(x) { x * 2 }
puts "Stabby lambda: #{my_stabby.call(5)}"

# Lambda vs Proc - argument handling
puts "\n=== LAMBDA VS PROC - ARGUMENTS ==="

my_proc = Proc.new { |a, b| puts "a=#{a}, b=#{b}" }
my_lambda = lambda { |a, b| puts "a=#{a}, b=#{b}" }

puts "Proc with wrong args:"
my_proc.call(1)  # Works, b is nil

puts "Lambda with wrong args:"
begin
  my_lambda.call(1)  # Raises error
rescue ArgumentError => e
  puts "Error: #{e.message}"
end

# Lambda vs Proc - return behavior
puts "\n=== LAMBDA VS PROC - RETURN ==="

def test_proc
  my_proc = Proc.new { return "from proc" }
  my_proc.call
  "after proc"  # Never reached
end

def test_lambda
  my_lambda = lambda { return "from lambda" }
  my_lambda.call
  "after lambda"  # This is reached
end

puts "Proc: #{test_proc}"
puts "Lambda: #{test_lambda}"

# Lambda with multiple parameters
puts "\n=== MULTIPLE PARAMETERS ==="

adder = ->(a, b) { a + b }
puts "5 + 3 = #{adder.call(5, 3)}"

calculator = ->(a, b, op) {
  case op
  when :add then a + b
  when :sub then a - b
  when :mul then a * b
  when :div then a / b
  end
}

puts "10 + 5 = #{calculator.call(10, 5, :add)}"
puts "10 * 5 = #{calculator.call(10, 5, :mul)}"

# Lambda without parameters
puts "\n=== NO PARAMETERS ==="

greeter = -> { puts "Hello, World!" }
greeter.call

timestamp = -> { Time.now }
puts "Current time: #{timestamp.call}"

# Lambda with default parameters
puts "\n=== DEFAULT PARAMETERS ==="

greet = ->(name = 'Guest') { "Hello, #{name}!" }
puts greet.call
puts greet.call('Alice')

# Storing lambdas
puts "\n=== STORING LAMBDAS ==="

operations = {
  square: ->(x) { x ** 2 },
  cube: ->(x) { x ** 3 },
  sqrt: ->(x) { Math.sqrt(x) }
}

puts "Square of 5: #{operations[:square].call(5)}"
puts "Cube of 3: #{operations[:cube].call(3)}"
puts "Sqrt of 16: #{operations[:sqrt].call(16)}"

# Lambda closures
puts "\n=== LAMBDA CLOSURES ==="

def make_multiplier(factor)
  ->(n) { n * factor }
end

times_two = make_multiplier(2)
times_ten = make_multiplier(10)

puts "5 * 2 = #{times_two.call(5)}"
puts "5 * 10 = #{times_ten.call(5)}"

# Higher-order functions
puts "\n=== HIGHER-ORDER FUNCTIONS ==="

def apply_twice(lambda, value)
  lambda.call(lambda.call(value))
end

double = ->(x) { x * 2 }
increment = ->(x) { x + 1 }

puts "Apply double twice to 3: #{apply_twice(double, 3)}"
puts "Apply increment twice to 5: #{apply_twice(increment, 5)}"

# Filter, map with lambdas
puts "\n=== FUNCTIONAL PATTERNS ==="

numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

is_even = ->(n) { n.even? }
square = ->(n) { n ** 2 }

evens = numbers.select(&is_even)
puts "Evens: #{evens.inspect}"

squared = numbers.map(&square)
puts "Squared: #{squared.inspect}"

# Lambda composition
puts "\n=== LAMBDA COMPOSITION ==="

add_one = ->(x) { x + 1 }
multiply_two = ->(x) { x * 2 }

# Compose: (add_one ∘ multiply_two)
composed = ->(x) { add_one.call(multiply_two.call(x)) }
puts "Composed (5): #{composed.call(5)}"  # (5 * 2) + 1 = 11

# Using >> operator
chained = multiply_two >> add_one
puts "Chained (5): #{chained.call(5)}"

# Partial application
puts "\n=== PARTIAL APPLICATION ==="

add = ->(a, b) { a + b }
curried_add = add.curry

add_five = curried_add.call(5)
puts "Partial application: #{add_five.call(10)}"

# Lambda for configuration
puts "\n=== LAMBDA FOR CONFIGURATION ==="

class Validator
  def initialize(&validation_lambda)
    @validator = validation_lambda
  end

  def valid?(value)
    @validator.call(value)
  end
end

email_validator = Validator.new { |v| v.match?(/\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i) }
puts "Valid email: #{email_validator.valid?('test@example.com')}"
puts "Invalid email: #{email_validator.valid?('invalid')}"

# Lambda in array operations
puts "\n=== LAMBDA IN ARRAY OPS ==="

sort_by_length = ->(a, b) { a.length <=> b.length }
words = ['ruby', 'python', 'go', 'javascript']
sorted = words.sort(&sort_by_length)
puts "Sorted by length: #{sorted.inspect}"

# Lambda arity
puts "\n=== LAMBDA ARITY ==="

lambda1 = ->(a) { a }
lambda2 = ->(a, b) { a + b }
lambda3 = ->(a, b, c) { a + b + c }

puts "Lambda1 arity: #{lambda1.arity}"
puts "Lambda2 arity: #{lambda2.arity}"
puts "Lambda3 arity: #{lambda3.arity}"

# Checking if lambda
puts "\n=== CHECKING IF LAMBDA ==="

my_lambda = ->(x) { x }
my_proc = Proc.new { |x| x }

puts "my_lambda is lambda?: #{my_lambda.lambda?}"
puts "my_proc is lambda?: #{my_proc.lambda?}"
