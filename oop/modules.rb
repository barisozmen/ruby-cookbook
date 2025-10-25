#!/usr/bin/env ruby

# Modules and mixins in Ruby

puts "=== BASIC MODULE ==="

module Greetable
  def greet
    "Hello from #{self.class}"
  end
end

class Person
  include Greetable

  def initialize(name)
    @name = name
  end
end

person = Person.new('Alice')
puts person.greet

# Module as namespace
puts "\n=== MODULE AS NAMESPACE ==="

module Math
  PI = 3.14159

  def self.circle_area(radius)
    PI * radius ** 2
  end

  def self.square_area(side)
    side ** 2
  end
end

puts "Circle area: #{Math.circle_area(5)}"
puts "Square area: #{Math.square_area(4)}"

# Multiple modules
puts "\n=== MULTIPLE MODULES ==="

module Swimmable
  def swim
    "Swimming..."
  end
end

module Flyable
  def fly
    "Flying..."
  end
end

class Duck
  include Swimmable
  include Flyable
end

duck = Duck.new
puts duck.swim
puts duck.fly

# Module with instance variables
puts "\n=== MODULE WITH INSTANCE VARIABLES ==="

module Identifiable
  def set_id(id)
    @id = id
  end

  def get_id
    @id
  end
end

class User
  include Identifiable

  def initialize(name)
    @name = name
  end
end

user = User.new('Bob')
user.set_id(123)
puts "User ID: #{user.get_id}"

# Extend vs Include
puts "\n=== EXTEND VS INCLUDE ==="

module Describable
  def describe
    "I am describable"
  end
end

class Animal
  extend Describable  # Adds as class method
end

class Plant
  include Describable  # Adds as instance method
end

puts Animal.describe  # Class method
plant = Plant.new
puts plant.describe   # Instance method

# Module constants
puts "\n=== MODULE CONSTANTS ==="

module Config
  DATABASE_HOST = 'localhost'
  DATABASE_PORT = 5432
  API_VERSION = 'v1'
end

puts "Database: #{Config::DATABASE_HOST}:#{Config::DATABASE_PORT}"
puts "API Version: #{Config::API_VERSION}"

# Prepend
puts "\n=== PREPEND ==="

module Logging
  def save
    puts "Logging before save..."
    super  # Calls original save method
    puts "Logging after save..."
  end
end

class Document
  prepend Logging  # Module methods called before class methods

  def save
    puts "Saving document..."
  end
end

doc = Document.new
doc.save

# Module method lookup
puts "\n=== METHOD LOOKUP ==="

module A
  def test
    "From A"
  end
end

module B
  def test
    "From B"
  end
end

class MyClass
  include A
  include B  # B's methods override A's
end

obj = MyClass.new
puts obj.test
puts "Ancestors: #{MyClass.ancestors.inspect}"

# Module hooks
puts "\n=== MODULE HOOKS ==="

module Tracked
  def self.included(base)
    puts "#{self} included in #{base}"
  end

  def self.extended(base)
    puts "#{self} extended by #{base}"
  end

  def self.prepended(base)
    puts "#{self} prepended to #{base}"
  end
end

class Widget
  include Tracked
end

# Module as mixin for class methods
puts "\n=== CLASS METHODS VIA MODULE ==="

module ClassMethods
  def all
    @all ||= []
  end

  def create(name)
    instance = new(name)
    all << instance
    instance
  end
end

class Product
  extend ClassMethods

  attr_reader :name

  def initialize(name)
    @name = name
  end
end

Product.create('Laptop')
Product.create('Mouse')
Product.create('Keyboard')

puts "All products: #{Product.all.map(&:name).join(', ')}"

# Module with included hook for class methods
puts "\n=== INCLUDED HOOK PATTERN ==="

module Timestampable
  def self.included(base)
    base.extend(ClassMethods)
  end

  module ClassMethods
    def timestamp_format
      "%Y-%m-%d %H:%M:%S"
    end
  end

  def created_at
    @created_at ||= Time.now.strftime(self.class.timestamp_format)
  end
end

class Article
  include Timestampable

  def initialize(title)
    @title = title
  end
end

article = Article.new('My Article')
puts "Created at: #{article.created_at}"
puts "Format: #{Article.timestamp_format}"

# Comparable module
puts "\n=== COMPARABLE MODULE ==="

class Temperature
  include Comparable

  attr_reader :celsius

  def initialize(celsius)
    @celsius = celsius
  end

  def <=>(other)
    @celsius <=> other.celsius
  end

  def to_s
    "#{@celsius}°C"
  end
end

t1 = Temperature.new(20)
t2 = Temperature.new(25)
t3 = Temperature.new(15)

puts "#{t1} < #{t2}: #{t1 < t2}"
puts "#{t1} > #{t3}: #{t1 > t3}"
puts "Sorted: #{[t1, t2, t3].sort.map(&:to_s).join(', ')}"

# Enumerable module
puts "\n=== ENUMERABLE MODULE ==="

class Playlist
  include Enumerable

  def initialize
    @songs = []
  end

  def add(song)
    @songs << song
  end

  def each(&block)
    @songs.each(&block)
  end
end

playlist = Playlist.new
playlist.add('Song 1')
playlist.add('Song 2')
playlist.add('Song 3')

puts "Songs:"
playlist.each { |song| puts "  #{song}" }
puts "First: #{playlist.first}"
puts "Count: #{playlist.count}"

# Module function
puts "\n=== MODULE FUNCTION ==="

module Utils
  def self.reverse_string(str)
    str.reverse
  end

  def self.capitalize_words(str)
    str.split.map(&:capitalize).join(' ')
  end

  module_function :reverse_string, :capitalize_words
end

puts Utils.reverse_string('hello')
puts Utils.capitalize_words('hello world')

# Nested modules
puts "\n=== NESTED MODULES ==="

module App
  module Models
    class User
      def initialize(name)
        @name = name
      end

      def to_s
        "User: #{@name}"
      end
    end
  end

  module Services
    class UserService
      def self.create(name)
        Models::User.new(name)
      end
    end
  end
end

user = App::Services::UserService.create('Charlie')
puts user

# Module with state
puts "\n=== MODULE WITH STATE ==="

module Counter
  @count = 0

  def self.increment
    @count += 1
  end

  def self.current
    @count
  end

  def self.reset
    @count = 0
  end
end

Counter.increment
Counter.increment
Counter.increment
puts "Count: #{Counter.current}"
Counter.reset
puts "After reset: #{Counter.current}"

# Refinements (scoped monkey patching)
puts "\n=== REFINEMENTS ==="

module StringExtensions
  refine String do
    def shouted
      upcase + "!!!"
    end
  end
end

class Message
  using StringExtensions

  def initialize(text)
    @text = text
  end

  def shout
    @text.shouted
  end
end

message = Message.new('hello')
puts message.shout

# "hello".shouted  # Error: undefined method (refinement not active here)
