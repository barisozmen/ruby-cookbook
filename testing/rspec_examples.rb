# RSpec testing examples
# Run with: rspec rspec_examples.rb

require 'rspec'

# Class to test
class Calculator
  def add(a, b)
    a + b
  end

  def divide(a, b)
    raise ArgumentError, 'Cannot divide by zero' if b.zero?
    a / b
  end
end

class User
  attr_accessor :name, :age

  def initialize(name, age)
    @name = name
    @age = age
  end

  def adult?
    age >= 18
  end
end

# RSpec tests
RSpec.describe Calculator do
  describe '#add' do
    it 'adds two numbers' do
      calc = Calculator.new
      expect(calc.add(2, 3)).to eq(5)
    end

    it 'handles negative numbers' do
      calc = Calculator.new
      expect(calc.add(-1, 1)).to eq(0)
    end
  end

  describe '#divide' do
    it 'divides two numbers' do
      calc = Calculator.new
      expect(calc.divide(10, 2)).to eq(5)
    end

    it 'raises error when dividing by zero' do
      calc = Calculator.new
      expect { calc.divide(10, 0) }.to raise_error(ArgumentError)
    end
  end
end

RSpec.describe User do
  describe '#adult?' do
    it 'returns true for adults' do
      user = User.new('Alice', 25)
      expect(user.adult?).to be true
    end

    it 'returns false for minors' do
      user = User.new('Bob', 15)
      expect(user.adult?).to be false
    end
  end

  it 'has a name' do
    user = User.new('Charlie', 30)
    expect(user.name).to eq('Charlie')
  end
end

puts "Run this file with: rspec #{__FILE__}"
