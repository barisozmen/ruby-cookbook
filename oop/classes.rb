#!/usr/bin/env ruby

# Classes and objects in Ruby

puts "=== BASIC CLASS ==="

class Person
  def initialize(name, age)
    @name = name
    @age = age
  end

  def introduce
    "Hi, I'm #{@name} and I'm #{@age} years old"
  end
end

person = Person.new('Alice', 30)
puts person.introduce

# Attribute accessors
puts "\n=== ATTRIBUTE ACCESSORS ==="

class User
  attr_reader :name      # Read-only
  attr_writer :password  # Write-only
  attr_accessor :email   # Read and write

  def initialize(name, email)
    @name = name
    @email = email
  end
end

user = User.new('Bob', 'bob@example.com')
puts "Name: #{user.name}"
puts "Email: #{user.email}"

user.email = 'newemail@example.com'
puts "Updated email: #{user.email}"

user.password = 'secret'  # Can write
# puts user.password  # Error: no reader method

# Instance variables
puts "\n=== INSTANCE VARIABLES ==="

class Counter
  def initialize
    @count = 0
  end

  def increment
    @count += 1
  end

  def decrement
    @count -= 1
  end

  def value
    @count
  end
end

counter = Counter.new
counter.increment
counter.increment
counter.increment
puts "Counter value: #{counter.value}"

# Class variables and methods
puts "\n=== CLASS VARIABLES AND METHODS ==="

class Animal
  @@count = 0

  def initialize(name)
    @name = name
    @@count += 1
  end

  def self.total_count
    @@count
  end

  def self.describe
    "Animals are living creatures"
  end
end

dog = Animal.new('Buddy')
cat = Animal.new('Whiskers')
bird = Animal.new('Tweety')

puts "Total animals: #{Animal.total_count}"
puts Animal.describe

# Constants
puts "\n=== CONSTANTS ==="

class Circle
  PI = 3.14159

  def initialize(radius)
    @radius = radius
  end

  def area
    PI * @radius ** 2
  end

  def circumference
    2 * PI * @radius
  end
end

circle = Circle.new(5)
puts "Area: #{circle.area}"
puts "Circumference: #{circle.circumference}"
puts "PI constant: #{Circle::PI}"

# Private and protected methods
puts "\n=== PRIVATE AND PROTECTED ==="

class BankAccount
  def initialize(balance)
    @balance = balance
  end

  def deposit(amount)
    @balance += amount
    log_transaction("Deposited #{amount}")
  end

  def withdraw(amount)
    if amount <= @balance
      @balance -= amount
      log_transaction("Withdrew #{amount}")
    else
      "Insufficient funds"
    end
  end

  def balance
    @balance
  end

  def transfer(other_account, amount)
    if amount <= @balance
      @balance -= amount
      other_account.receive(amount)
    end
  end

  protected

  def receive(amount)
    @balance += amount
  end

  private

  def log_transaction(message)
    puts "[LOG] #{message}"
  end
end

account = BankAccount.new(1000)
account.deposit(500)
puts "Balance: #{account.balance}"

account2 = BankAccount.new(500)
account.transfer(account2, 200)
puts "Account 1: #{account.balance}"
puts "Account 2: #{account2.balance}"

# Class instance variables
puts "\n=== CLASS INSTANCE VARIABLES ==="

class Product
  @products = []

  class << self
    attr_accessor :products

    def add(product)
      @products ||= []
      @products << product
    end

    def all
      @products || []
    end
  end

  def initialize(name, price)
    @name = name
    @price = price
    self.class.add(self)
  end

  def to_s
    "#{@name}: $#{@price}"
  end
end

Product.new('Laptop', 1000)
Product.new('Mouse', 25)
Product.new('Keyboard', 75)

puts "All products:"
Product.all.each { |p| puts "  #{p}" }

# Inheritance
puts "\n=== INHERITANCE ==="

class Vehicle
  def initialize(brand)
    @brand = brand
  end

  def start
    "#{@brand} vehicle starting..."
  end
end

class Car < Vehicle
  def initialize(brand, model)
    super(brand)
    @model = model
  end

  def description
    "#{@brand} #{@model}"
  end
end

car = Car.new('Toyota', 'Camry')
puts car.description
puts car.start

# Method overriding
puts "\n=== METHOD OVERRIDING ==="

class Shape
  def area
    0
  end
end

class Rectangle < Shape
  def initialize(width, height)
    @width = width
    @height = height
  end

  def area
    @width * @height
  end
end

class Square < Rectangle
  def initialize(side)
    super(side, side)
  end
end

rectangle = Rectangle.new(5, 10)
square = Square.new(5)

puts "Rectangle area: #{rectangle.area}"
puts "Square area: #{square.area}"

# to_s method
puts "\n=== TO_S METHOD ==="

class Book
  def initialize(title, author)
    @title = title
    @author = author
  end

  def to_s
    "\"#{@title}\" by #{@author}"
  end
end

book = Book.new('1984', 'George Orwell')
puts "Book: #{book}"
puts book.to_s

# Struct - quick class creation
puts "\n=== STRUCT ==="

Point = Struct.new(:x, :y) do
  def distance_from_origin
    Math.sqrt(x**2 + y**2)
  end
end

point = Point.new(3, 4)
puts "Point: (#{point.x}, #{point.y})"
puts "Distance: #{point.distance_from_origin}"

# Struct with keyword arguments
Person = Struct.new(:name, :age, keyword_init: true)
person = Person.new(name: 'Alice', age: 30)
puts "Person: #{person.name}, #{person.age}"

# Class equality
puts "\n=== EQUALITY ==="

class Point2D
  attr_reader :x, :y

  def initialize(x, y)
    @x = x
    @y = y
  end

  def ==(other)
    @x == other.x && @y == other.y
  end

  def eql?(other)
    self.class == other.class && self == other
  end

  def hash
    [@x, @y].hash
  end
end

p1 = Point2D.new(1, 2)
p2 = Point2D.new(1, 2)
p3 = Point2D.new(3, 4)

puts "p1 == p2: #{p1 == p2}"
puts "p1 == p3: #{p1 == p3}"

# Singleton methods
puts "\n=== SINGLETON METHODS ==="

str = "Hello"
def str.shout
  upcase + "!!!"
end

puts str.shout
# "World".shout  # Error: undefined method

# Class reopening
puts "\n=== CLASS REOPENING ==="

class String
  def reverse_words
    split(' ').reverse.join(' ')
  end
end

puts "Hello World".reverse_words

# Alias method
puts "\n=== ALIAS METHOD ==="

class Calculator
  def add(a, b)
    a + b
  end

  alias_method :sum, :add
end

calc = Calculator.new
puts "Add: #{calc.add(5, 3)}"
puts "Sum: #{calc.sum(5, 3)}"
