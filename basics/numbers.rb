#!/usr/bin/env ruby

# Numeric operations and conversions in Ruby

puts "=== NUMBER BASICS ==="

# Number types
integer = 42
float = 3.14
rational = Rational(2, 3)
complex = Complex(2, 3)

puts "Integer: #{integer} (#{integer.class})"
puts "Float: #{float} (#{float.class})"
puts "Rational: #{rational} (#{rational.class})"
puts "Complex: #{complex} (#{complex.class})"

# Basic arithmetic
puts "\n=== BASIC ARITHMETIC ==="
a, b = 10, 3

puts "Addition: #{a} + #{b} = #{a + b}"
puts "Subtraction: #{a} - #{b} = #{a - b}"
puts "Multiplication: #{a} * #{b} = #{a * b}"
puts "Division: #{a} / #{b} = #{a / b}"  # Integer division
puts "Float division: #{a.to_f / b} = #{a.to_f / b}"
puts "Modulo: #{a} % #{b} = #{a % b}"
puts "Exponentiation: #{a} ** #{b} = #{a ** b}"

# Integer vs Float division
puts "\n=== DIVISION ==="
puts "10 / 3 = #{10 / 3} (integer division)"
puts "10.0 / 3 = #{10.0 / 3} (float division)"
puts "10.fdiv(3) = #{10.fdiv(3)} (force float division)"
puts "10.div(3) = #{10.div(3)} (integer division method)"
puts "10.divmod(3) = #{10.divmod(3).inspect} (quotient and remainder)"

# Numeric comparisons
puts "\n=== COMPARISONS ==="
puts "5 > 3: #{5 > 3}"
puts "5 < 3: #{5 < 3}"
puts "5 >= 5: #{5 >= 5}"
puts "5 <= 5: #{5 <= 5}"
puts "5 == 5: #{5 == 5}"
puts "5 != 3: #{5 != 3}"

# Spaceship operator
puts "5 <=> 3: #{5 <=> 3}"  # 1 if left > right
puts "3 <=> 5: #{3 <=> 5}"  # -1 if left < right
puts "5 <=> 5: #{5 <=> 5}"  # 0 if equal

# Number methods
puts "\n=== NUMBER METHODS ==="
num = -42.7

puts "Absolute value: #{num.abs}"
puts "Ceiling: #{num.ceil}"
puts "Floor: #{num.floor}"
puts "Round: #{num.round}"
puts "Round to 1 decimal: #{num.round(1)}"
puts "Truncate: #{num.truncate}"

# Even and odd
puts "\n=== EVEN AND ODD ==="
(1..5).each do |n|
  puts "#{n} is #{n.even? ? 'even' : 'odd'}"
end

# Zero checking
puts "\n=== ZERO CHECKING ==="
puts "0.zero?: #{0.zero?}"
puts "5.zero?: #{5.zero?}"
puts "0.0.zero?: #{0.0.zero?}"

# Number sign
puts "\n=== NUMBER SIGN ==="
[5, -5, 0].each do |n|
  puts "#{n}.positive?: #{n.positive?}, negative?: #{n.negative?}"
end

# Number ranges
puts "\n=== RANGES ==="
range1 = 1..10  # Inclusive
range2 = 1...10  # Exclusive

puts "Inclusive (1..10): #{range1.to_a.inspect}"
puts "Exclusive (1...10): #{range2.to_a.inspect}"
puts "Range includes 10?: #{range1.include?(10)}"
puts "Exclusive includes 10?: #{range2.include?(10)}"

# Iterating numbers
puts "\n=== ITERATING NUMBERS ==="
5.times { |i| print "#{i} " }
puts

1.upto(5) { |i| print "#{i} " }
puts

5.downto(1) { |i| print "#{i} " }
puts

0.step(10, 2) { |i| print "#{i} " }  # Step by 2
puts

# Number conversions
puts "\n=== NUMBER CONVERSIONS ==="
num = 42

puts "To float: #{num.to_f}"
puts "To string: #{num.to_s}"
puts "To binary: #{num.to_s(2)}"
puts "To octal: #{num.to_s(8)}"
puts "To hex: #{num.to_s(16)}"

# String to number
puts "\n=== STRING TO NUMBER ==="
puts "'42'.to_i = #{'42'.to_i}"
puts "'3.14'.to_f = #{'3.14'.to_f}"
puts "'FF'.to_i(16) = #{'FF'.to_i(16)}"  # Hex to decimal
puts "'101'.to_i(2) = #{'101'.to_i(2)}"  # Binary to decimal

# Parsing with Integer and Float
puts "Integer('42') = #{Integer('42')}"
puts "Float('3.14') = #{Float('3.14')}"

# Random numbers
puts "\n=== RANDOM NUMBERS ==="
puts "Random float (0 to 1): #{rand}"
puts "Random integer (0 to 9): #{rand(10)}"
puts "Random integer (5 to 15): #{rand(5..15)}"
puts "Random from array: #{[1, 2, 3, 4, 5].sample}"

# Math module
puts "\n=== MATH MODULE ==="
puts "PI: #{Math::PI}"
puts "E: #{Math::E}"
puts "Square root of 16: #{Math.sqrt(16)}"
puts "Power (2^3): #{Math.exp(3)}"
puts "Log of 10: #{Math.log(10)}"
puts "Log10 of 100: #{Math.log10(100)}"
puts "Sin(PI/2): #{Math.sin(Math::PI / 2)}"
puts "Cos(PI): #{Math.cos(Math::PI)}"

# Number formatting
puts "\n=== NUMBER FORMATTING ==="
price = 1234.567

puts "Fixed decimals: %.2f" % price
puts "With commas: #{price.round(2).to_s.reverse.gsub(/(\d{3})(?=\d)/, '\\1,').reverse}"
puts "Scientific: %.2e" % price

# Rational numbers
puts "\n=== RATIONAL NUMBERS ==="
r1 = Rational(2, 3)
r2 = Rational(3, 4)

puts "2/3 + 3/4 = #{r1 + r2}"
puts "2/3 * 3/4 = #{r1 * r2}"
puts "As float: #{r1.to_f}"

# Complex numbers
puts "\n=== COMPLEX NUMBERS ==="
c1 = Complex(2, 3)
c2 = Complex(4, 5)

puts "#{c1} + #{c2} = #{c1 + c2}"
puts "#{c1} * #{c2} = #{c1 * c2}"
puts "Real part: #{c1.real}"
puts "Imaginary part: #{c1.imag}"

# BigDecimal for precision
require 'bigdecimal'
puts "\n=== BIG DECIMAL ==="
bd1 = BigDecimal('0.1')
bd2 = BigDecimal('0.2')
puts "0.1 + 0.2 with floats: #{0.1 + 0.2}"
puts "0.1 + 0.2 with BigDecimal: #{bd1 + bd2}"

# Common numeric patterns
puts "\n=== COMMON PATTERNS ==="

# Sum of array
numbers = [1, 2, 3, 4, 5]
sum = numbers.sum
puts "Sum: #{sum}"

# Average
avg = numbers.sum / numbers.size.to_f
puts "Average: #{avg}"

# Factorial
def factorial(n)
  (1..n).reduce(1, :*)
end
puts "Factorial of 5: #{factorial(5)}"

# Fibonacci
def fibonacci(n)
  return n if n <= 1
  fibonacci(n - 1) + fibonacci(n - 2)
end
puts "Fibonacci(10): #{fibonacci(10)}"

# GCD and LCM
puts "\n=== GCD AND LCM ==="
puts "GCD of 12 and 8: #{12.gcd(8)}"
puts "LCM of 12 and 8: #{12.lcm(8)}"

# Prime checking
require 'prime'
puts "\n=== PRIME NUMBERS ==="
puts "Is 7 prime?: #{Prime.prime?(7)}"
puts "Is 10 prime?: #{Prime.prime?(10)}"
puts "First 10 primes: #{Prime.first(10).inspect}"

# Number clamping
puts "\n=== CLAMPING ==="
puts "15 clamped to 0..10: #{15.clamp(0..10)}"
puts "-5 clamped to 0..10: #{(-5).clamp(0..10)}"
puts "5 clamped to 0..10: #{5.clamp(0..10)}"
