#!/usr/bin/env ruby

# Dynamic methods and metaprogramming in Ruby

puts "=== DEFINE_METHOD ==="

class Person
  [:name, :age, :email].each do |attr|
    define_method(attr) do
      instance_variable_get("@#{attr}")
    end

    define_method("#{attr}=") do |value|
      instance_variable_set("@#{attr}", value)
    end
  end
end

person = Person.new
person.name = 'Alice'
person.age = 30
puts "Name: #{person.name}, Age: #{person.age}"

# METHOD_MISSING
puts "\n=== METHOD_MISSING ==="

class DynamicAttributes
  def initialize
    @attributes = {}
  end

  def method_missing(method_name, *args)
    method_str = method_name.to_s
    if method_str.end_with?('=')
      @attributes[method_str.chop.to_sym] = args.first
    else
      @attributes[method_name]
    end
  end

  def respond_to_missing?(method_name, include_private = false)
    true
  end
end

obj = DynamicAttributes.new
obj.foo = 'bar'
obj.baz = 'qux'
puts "foo: #{obj.foo}"
puts "baz: #{obj.baz}"

# SEND
puts "\n=== SEND ==="

str = "hello"
puts str.send(:upcase)
puts str.send(:capitalize)

# Call private methods
class Secret
  private
  def secret_method
    "This is secret"
  end
end

obj = Secret.new
puts obj.send(:secret_method)

# DEFINE_SINGLETON_METHOD
puts "\n=== DEFINE_SINGLETON_METHOD ==="

obj = "Hello"
obj.define_singleton_method(:shout) do
  self.upcase + "!!!"
end

puts obj.shout

# CLASS_EVAL / INSTANCE_EVAL
puts "\n=== CLASS_EVAL ==="

String.class_eval do
  def reverse_words
    split(' ').reverse.join(' ')
  end
end

puts "Hello World".reverse_words

# INSTANCE_EVAL
puts "\n=== INSTANCE_EVAL ==="

person = Object.new
person.instance_eval do
  @name = 'Bob'
  @age = 25
end

puts person.instance_variable_get(:@name)
puts person.instance_variable_get(:@age)

# CONST_SET / CONST_GET
puts "\n=== CONST_SET / CONST_GET ==="

class Config
end

Config.const_set(:DATABASE_HOST, 'localhost')
Config.const_set(:DATABASE_PORT, 5432)

puts "Host: #{Config.const_get(:DATABASE_HOST)}"
puts "Port: #{Config.const_get(:DATABASE_PORT)}"

# DEFINE_METHOD with closures
puts "\n=== DEFINE_METHOD WITH CLOSURES ==="

class Counter
  def self.create_counter(name)
    count = 0
    define_method(name) do
      count += 1
    end

    define_method("reset_#{name}") do
      count = 0
    end
  end
end

Counter.create_counter(:increment)
counter = Counter.new
puts counter.increment
puts counter.increment
puts counter.increment

# CLASS METHODS WITH DEFINE_METHOD
puts "\n=== CLASS METHODS ==="

class User
  @users = []

  class << self
    define_method(:create) do |name|
      user = new(name)
      @users ||= []
      @users << user
      user
    end

    define_method(:all) do
      @users || []
    end
  end

  attr_reader :name

  def initialize(name)
    @name = name
  end
end

User.create('Alice')
User.create('Bob')
puts "All users: #{User.all.map(&:name).join(', ')}"

# DYNAMIC CLASS CREATION
puts "\n=== DYNAMIC CLASS CREATION ==="

MyClass = Class.new do
  def greet
    "Hello from dynamic class!"
  end
end

obj = MyClass.new
puts obj.greet

# DYNAMIC MODULE CREATION
puts "\n=== DYNAMIC MODULE CREATION ==="

MyModule = Module.new do
  def helper_method
    "Helper from dynamic module"
  end
end

class TestClass
  include MyModule
end

obj = TestClass.new
puts obj.helper_method

# REMOVE_METHOD vs UNDEF_METHOD
puts "\n=== REMOVE_METHOD ==="

class Parent
  def greet
    "Hello from parent"
  end
end

class Child < Parent
  def greet
    "Hello from child"
  end
end

child = Child.new
puts child.greet

Child.class_eval do
  remove_method :greet
end

puts child.greet  # Now calls parent method

# MODULE_EVAL
puts "\n=== MODULE_EVAL ==="

module Helpers
end

Helpers.module_eval do
  def utility_method
    "Utility method"
  end
end

class Worker
  include Helpers
end

worker = Worker.new
puts worker.utility_method

# INSTANCE_VARIABLE_GET/SET
puts "\n=== INSTANCE VARIABLES ==="

class Box
  def initialize
    @content = 'secret'
  end
end

box = Box.new
puts "Content: #{box.instance_variable_get(:@content)}"

box.instance_variable_set(:@content, 'new secret')
puts "New content: #{box.instance_variable_get(:@content)}"

# List all instance variables
box.instance_variable_set(:@color, 'red')
puts "All variables: #{box.instance_variables.inspect}"

# METHOD INTROSPECTION
puts "\n=== METHOD INTROSPECTION ==="

puts "String methods (first 10): #{String.instance_methods.first(10).inspect}"
puts "String private methods (first 5): #{String.private_instance_methods.first(5).inspect}"

# RESPOND_TO?
puts "\n=== RESPOND_TO? ==="

str = "hello"
puts "Responds to upcase?: #{str.respond_to?(:upcase)}"
puts "Responds to foo?: #{str.respond_to?(:foo)}"

# ALIAS_METHOD
puts "\n=== ALIAS_METHOD ==="

class Calculator
  def add(a, b)
    a + b
  end

  alias_method :sum, :add
  alias_method :plus, :add
end

calc = Calculator.new
puts "add: #{calc.add(5, 3)}"
puts "sum: #{calc.sum(5, 3)}"
puts "plus: #{calc.plus(5, 3)}"
