#!/usr/bin/env ruby

# Blocks and Procs in Ruby

puts "=== BASIC BLOCKS ==="

# Block with each
[1, 2, 3, 4, 5].each do |num|
  puts num * 2
end

# Single-line block
[1, 2, 3].each { |n| print "#{n} " }
puts

# Block with parameters
puts "\n=== BLOCKS WITH PARAMETERS ==="

def greet
  yield('Alice')
  yield('Bob')
end

greet { |name| puts "Hello, #{name}!" }

# Block with return value
puts "\n=== BLOCKS WITH RETURN VALUES ==="

def calculate
  result = yield(5, 3)
  puts "Result: #{result}"
end

calculate { |a, b| a + b }
calculate { |a, b| a * b }

# Block given?
puts "\n=== BLOCK_GIVEN? ==="

def maybe_yield
  if block_given?
    yield
  else
    puts "No block provided"
  end
end

maybe_yield { puts "Block executed!" }
maybe_yield

# Proc objects
puts "\n=== PROC OBJECTS ==="

my_proc = Proc.new { |x| x * 2 }
puts "Proc result: #{my_proc.call(5)}"

# Alternative call syntax
puts "Using []: #{my_proc[10]}"
puts "Using (): #{my_proc.(15)}"

# Passing proc to method
puts "\n=== PASSING PROC TO METHOD ==="

def execute(proc, value)
  proc.call(value)
end

doubler = Proc.new { |x| x * 2 }
tripler = Proc.new { |x| x * 3 }

puts execute(doubler, 5)
puts execute(tripler, 5)

# Block to proc conversion
puts "\n=== BLOCK TO PROC ==="

def accepts_proc(&block)
  block.call('Hello')
end

accepts_proc { |msg| puts msg }

# Proc with multiple parameters
puts "\n=== PROC WITH MULTIPLE PARAMETERS ==="

adder = Proc.new { |a, b| a + b }
puts "5 + 3 = #{adder.call(5, 3)}"

# Storing procs
puts "\n=== STORING PROCS ==="

operations = {
  add: Proc.new { |a, b| a + b },
  subtract: Proc.new { |a, b| a - b },
  multiply: Proc.new { |a, b| a * b },
  divide: Proc.new { |a, b| a / b }
}

puts "10 + 5 = #{operations[:add].call(10, 5)}"
puts "10 - 5 = #{operations[:subtract].call(10, 5)}"

# Proc arity
puts "\n=== PROC ARITY ==="

proc1 = Proc.new { |a, b| a + b }
proc2 = Proc.new { |a, b, c| a + b + c }

puts "Proc1 arity: #{proc1.arity}"
puts "Proc2 arity: #{proc2.arity}"

# Symbol to proc
puts "\n=== SYMBOL TO PROC ==="

numbers = [1, 2, 3, 4, 5]
puts "Even: #{numbers.select(&:even?).inspect}"
puts "Strings: #{numbers.map(&:to_s).inspect}"

names = ['alice', 'bob', 'charlie']
puts "Capitalized: #{names.map(&:capitalize).inspect}"

# Closure example
puts "\n=== CLOSURES ==="

def make_counter
  count = 0
  Proc.new { count += 1 }
end

counter1 = make_counter
counter2 = make_counter

puts "Counter1: #{counter1.call}"
puts "Counter1: #{counter1.call}"
puts "Counter2: #{counter2.call}"

# Returning procs
puts "\n=== RETURNING PROCS ==="

def multiplier(factor)
  Proc.new { |n| n * factor }
end

times_two = multiplier(2)
times_three = multiplier(3)

puts "5 * 2 = #{times_two.call(5)}"
puts "5 * 3 = #{times_three.call(5)}"

# Proc composition
puts "\n=== PROC COMPOSITION ==="

double = Proc.new { |x| x * 2 }
add_one = Proc.new { |x| x + 1 }

# Manual composition
result = add_one.call(double.call(5))
puts "double then add_one (5): #{result}"

# Using >> operator (Ruby 2.6+)
composed = double >> add_one
puts "Composed: #{composed.call(5)}"

# Currying
puts "\n=== CURRYING ==="

add = Proc.new { |x, y| x + y }
curried_add = add.curry

add_five = curried_add.call(5)
puts "5 + 3 = #{add_five.call(3)}"
puts "5 + 7 = #{add_five.call(7)}"
