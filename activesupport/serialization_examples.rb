#!/usr/bin/env ruby
# frozen_string_literal: true

# ActiveSupport Serialization Examples - Data Transformation Elegance
# Following the Rails doctrine: Optimize for programmer happiness and exalt beautiful code
#
# This file demonstrates the most elegant serialization patterns
# that ActiveSupport provides for data transformation.

require 'active_support/all'


puts "🔄 ActiveSupport Serialization Examples - Data Transformation Elegance"
puts "=" * 60

# =============================================================================
# JSON SERIALIZATION - The Art of Data Exchange
# =============================================================================

puts "\n📄 JSON SERIALIZATION - The Art of Data Exchange"
puts "-" * 30

# Example 1: Basic JSON serialization
class User
  attr_accessor :id, :name, :email, :created_at, :profile

  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
    @created_at ||= Time.current
    @profile ||= {}
  end

  def to_json(options = {})
    {
      id: id,
      name: name,
      email: email,
      created_at: created_at,
      profile: profile
    }.to_json(options)
  end

  def as_json(options = {})
    {
      id: id,
      name: name,
      email: email,
      created_at: created_at,
      profile: profile
    }
  end
end

# Create a user and demonstrate JSON serialization
user = User.new(
  name: 'John Doe',
  email: 'john@example.com',
  profile: { age: 30, city: 'New York' }
)

puts "User JSON serialization:"
puts "  to_json: #{user.to_json}"
puts "  as_json: #{user.as_json}"

# Example 2: JSON serialization with options
puts "\nJSON serialization with options:"
puts "  with pretty printing: #{JSON.pretty_generate(user.as_json)}"
puts "  with custom root: #{user.as_json(root: true)}"

# Example 3: Array serialization
users = [
  User.new(name: 'Alice', email: 'alice@example.com'),
  User.new(name: 'Bob', email: 'bob@example.com')
]

puts "\nArray serialization:"
puts "  users.to_json: #{users.to_json}"

# =============================================================================
# XML SERIALIZATION - Structured Data Beauty
# =============================================================================

puts "\n\n📋 XML SERIALIZATION - Structured Data Beauty"
puts "-" * 30

# Example 4: Basic XML serialization
class Product
  attr_accessor :id, :name, :price, :description, :tags

  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
    @tags ||= []
  end

  def to_xml(options = {})
    {
      id: id,
      name: name,
      price: price,
      description: description,
      tags: tags
    }.to_xml(options)
  end

  def as_xml(options = {})
    {
      id: id,
      name: name,
      price: price,
      description: description,
      tags: tags
    }
  end
end

# Create a product and demonstrate XML serialization
product = Product.new(
  name: 'Ruby on Rails Guide',
  price: 29.99,
  description: 'A comprehensive guide to Ruby on Rails',
  tags: ['ruby', 'rails', 'programming', 'web']
)

puts "Product XML serialization:"
puts "  to_xml: #{product.to_xml}"

# Example 5: XML serialization with custom root
puts "\nXML serialization with custom root:"
puts "  with custom root: #{product.to_xml(root: 'book')}"

# =============================================================================
# CUSTOM SERIALIZATION - Tailored Data Formats
# =============================================================================

puts "\n\n🎨 CUSTOM SERIALIZATION - Tailored Data Formats"
puts "-" * 30

# Example 6: CSV serialization
class CsvSerializable
  def self.to_csv(collection, attributes = [])
    return '' if collection.empty?
    
    # Get attributes from first object if not specified
    attributes = collection.first.attributes.keys if attributes.empty?
    
    # Generate CSV header
    header = attributes.join(',')
    
    # Generate CSV rows
    rows = collection.map do |item|
      attributes.map { |attr| item.send(attr) }.join(',')
    end
    
    [header, *rows].join("\n")
  end
end

# Example 7: YAML serialization
class YamlSerializable
  def self.to_yaml(collection)
    collection.map(&:as_yaml).join("\n---\n")
  end

  def as_yaml
    {
      id: id,
      name: name,
      email: email
    }.to_yaml
  end
end

# =============================================================================
# SERIALIZATION CONCERNS - Reusable Patterns
# =============================================================================

puts "\n\n🧩 SERIALIZATION CONCERNS - Reusable Patterns"
puts "-" * 30

# Example 8: A concern for JSON serialization
module JsonSerializable
  extend ActiveSupport::Concern

  included do
    class_attribute :json_attributes, default: []
    class_attribute :json_root, default: false
  end

  def to_json(options = {})
    as_json(options).to_json(options)
  end

  def as_json(options = {})
    result = json_attributes.each_with_object({}) do |attr, hash|
      hash[attr] = send(attr)
    end

    if json_root
      { self.class.name.underscore => result }
    else
      result
    end
  end

  class_methods do
    def json_attributes(*attributes)
      self.json_attributes = attributes
    end

    def json_root(value = true)
      self.json_root = value
    end
  end
end

# Example 9: A concern for XML serialization
module XmlSerializable
  extend ActiveSupport::Concern

  included do
    class_attribute :xml_attributes, default: []
    class_attribute :xml_root, default: nil
  end

  def to_xml(options = {})
    as_xml(options).to_xml(options)
  end

  def as_xml(options = {})
    result = xml_attributes.each_with_object({}) do |attr, hash|
      hash[attr] = send(attr)
    end

    if xml_root
      { xml_root => result }
    else
      result
    end
  end

  class_methods do
    def xml_attributes(*attributes)
      self.xml_attributes = attributes
    end

    def xml_root(value)
      self.xml_root = value
    end
  end
end

# Example 10: A concern for CSV serialization
module CsvSerializable
  extend ActiveSupport::Concern

  included do
    class_attribute :csv_attributes, default: []
  end

  def to_csv
    csv_attributes.map { |attr| send(attr) }.join(',')
  end

  class_methods do
    def csv_attributes(*attributes)
      self.csv_attributes = attributes
    end

    def to_csv(collection)
      return '' if collection.empty?
      
      header = csv_attributes.join(',')
      rows = collection.map(&:to_csv)
      
      [header, *rows].join("\n")
    end
  end
end

# =============================================================================
# ADVANCED SERIALIZATION PATTERNS
# =============================================================================

puts "\n\n🔬 ADVANCED SERIALIZATION PATTERNS"
puts "-" * 30

# Example 11: Nested serialization
class Author
  include JsonSerializable
  
  attr_accessor :id, :name, :email
  
  json_attributes :id, :name, :email
  
  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
  end
end

class Book
  include JsonSerializable
  
  attr_accessor :id, :title, :author, :published_at
  
  json_attributes :id, :title, :author, :published_at
  
  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
    @published_at ||= Time.current
  end
  
  def as_json(options = {})
    super.merge(
      author: author.as_json(options),
      published_at: published_at.iso8601
    )
  end
end

# Create nested objects
author = Author.new(name: 'David Heinemeier Hansson', email: 'dhh@example.com')
book = Book.new(
  title: 'Getting Real',
  author: author,
  published_at: Time.current
)

puts "Nested serialization:"
puts "  Book JSON: #{book.to_json}"

# Example 12: Conditional serialization
class ConditionalSerializable
  include JsonSerializable
  
  attr_accessor :id, :name, :email, :admin, :created_at
  
  json_attributes :id, :name, :email, :admin, :created_at
  
  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
    @created_at ||= Time.current
  end
  
  def as_json(options = {})
    result = super(options)
    
    # Remove sensitive data for non-admin users
    unless options[:admin] || admin
      result.delete(:email)
      result.delete(:created_at)
    end
    
    result
  end
end

# Create conditional serializable object
user = ConditionalSerializable.new(
  name: 'John Doe',
  email: 'john@example.com',
  admin: false
)

puts "\nConditional serialization:"
puts "  As regular user: #{user.to_json}"
puts "  As admin: #{user.to_json(admin: true)}"

# =============================================================================
# SERIALIZATION VALIDATION
# =============================================================================

puts "\n\n✅ SERIALIZATION VALIDATION"
puts "-" * 30

# Example 13: Serialization validation
class ValidatedSerializable
  include JsonSerializable
  
  attr_accessor :id, :name, :email, :age
  
  json_attributes :id, :name, :email, :age
  
  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
  end
  
  def valid?
    name.present? && email.present? && age.present?
  end
  
  def as_json(options = {})
    if valid?
      super(options)
    else
      { error: 'Invalid data' }
    end
  end
end

# Create validated serializable object
valid_user = ValidatedSerializable.new(
  name: 'Jane Doe',
  email: 'jane@example.com',
  age: 30
)

invalid_user = ValidatedSerializable.new(
  name: 'Invalid User',
  email: '',
  age: nil
)

puts "Serialization validation:"
puts "  Valid user: #{valid_user.to_json}"
puts "  Invalid user: #{invalid_user.to_json}"

# =============================================================================
# SERIALIZATION CACHING
# =============================================================================

puts "\n\n💾 SERIALIZATION CACHING"
puts "-" * 30

# Example 14: Cached serialization
class CachedSerializable
  include JsonSerializable
  
  attr_accessor :id, :name, :email, :updated_at
  
  json_attributes :id, :name, :email, :updated_at
  
  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
    @updated_at ||= Time.current
  end
  
  def cache_key
    "#{self.class.name.underscore}:#{id}:#{updated_at.to_i}"
  end
  
  def to_json_cached(options = {})
    Rails.cache.fetch(cache_key, expires_in: 1.hour) do
      to_json(options)
    end
  end
end

# Create cached serializable object
cached_user = CachedSerializable.new(
  name: 'Cached User',
  email: 'cached@example.com'
)

puts "Cached serialization:"
puts "  Cache key: #{cached_user.cache_key}"
puts "  Cached JSON: #{cached_user.to_json_cached}"

# =============================================================================
# DEMONSTRATION - Real-World Serialization
# =============================================================================

puts "\n\n🎭 DEMONSTRATION - Real-World Serialization"
puts "-" * 30

# Example 15: API response serialization
class ApiResponse
  attr_accessor :data, :meta, :errors
  
  def initialize(data: nil, meta: {}, errors: [])
    @data = data
    @meta = meta
    @errors = errors
  end
  
  def success?
    errors.empty?
  end
  
  def as_json(options = {})
    {
      success: success?,
      data: data,
      meta: meta,
      errors: errors
    }
  end
  
  def to_json(options = {})
    as_json(options).to_json(options)
  end
end

# Create API responses
success_response = ApiResponse.new(
  data: { users: [user.as_json] },
  meta: { total: 1, page: 1 }
)

error_response = ApiResponse.new(
  data: nil,
  errors: ['User not found', 'Invalid email format']
)

puts "API response serialization:"
puts "  Success response: #{success_response.to_json}"
puts "  Error response: #{error_response.to_json}"

# Example 16: Batch serialization
class BatchSerializer
  def self.serialize_collection(collection, serializer_class, options = {})
    collection.map do |item|
      serializer_class.new(item).as_json(options)
    end
  end
end

# Create a collection serializer
class UserSerializer
  def initialize(user)
    @user = user
  end
  
  def as_json(options = {})
    {
      id: @user.id,
      name: @user.name,
      email: @user.email
    }
  end
end

# Serialize a collection
users = [
  User.new(name: 'Alice', email: 'alice@example.com'),
  User.new(name: 'Bob', email: 'bob@example.com')
]

serialized_users = BatchSerializer.serialize_collection(users, UserSerializer)

puts "\nBatch serialization:"
puts "  Serialized users: #{serialized_users.to_json}"

puts "\n\n🎉 ActiveSupport Serialization Examples - Where Data Meets Elegance!"
puts "These patterns make data transformation intuitive, flexible, and maintainable."