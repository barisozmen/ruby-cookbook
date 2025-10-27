#!/usr/bin/env ruby
# frozen_string_literal: true

# ActiveSupport Concern & Module Examples - Modular Elegance
# Following the Rails doctrine: Optimize for programmer happiness and exalt beautiful code
#
# This file demonstrates the most elegant ways to use ActiveSupport::Concern
# and create beautiful, reusable modules.

require 'active_support/all'


puts "🧩 ActiveSupport Concern & Module Examples - Modular Elegance"
puts "=" * 60

# =============================================================================
# ACTIVESUPPORT::CONCERN - The Foundation of Modular Design
# =============================================================================

puts "\n🔧 ACTIVESUPPORT::CONCERN"
puts "-" * 30

# Example 1: A simple concern for logging
module Loggable
  extend ActiveSupport::Concern

  included do
    # Class methods and callbacks go here
    before_action :log_request if respond_to?(:before_action)
  end

  # Instance methods
  def log(message)
    puts "[#{self.class.name}] #{message}"
  end

  def log_error(error)
    puts "[#{self.class.name}] ERROR: #{error.message}"
  end

  # Class methods
  class_methods do
    def log_level(level)
      @log_level = level
    end

    def current_log_level
      @log_level || :info
    end
  end
end

# Example 2: A concern for caching
module Cacheable
  extend ActiveSupport::Concern

  included do
    # Class-level configuration
    class_attribute :cache_duration, default: 1.hour
    class_attribute :cache_key_prefix, default: -> { name.underscore }
  end

  # Instance methods
  def cache_key
    "#{self.class.cache_key_prefix}/#{id}"
  end

  def cached_method(method_name, *args)
    Rails.cache.fetch("#{cache_key}/#{method_name}/#{args.hash}", expires_in: self.class.cache_duration) do
      send(method_name, *args)
    end
  end

  # Class methods
  class_methods do
    def cache_for(duration)
      self.cache_duration = duration
    end

    def cache_with_prefix(prefix)
      self.cache_key_prefix = prefix
    end
  end
end

# Example 3: A concern for validation
module Validatable
  extend ActiveSupport::Concern

  included do
    # Class-level validations
    validates :name, presence: true if respond_to?(:validates)
  end

  # Instance methods
  def valid_email?(email)
    email.present? && email.match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
  end

  def valid_phone?(phone)
    phone.present? && phone.match?(/\A\+?[\d\s\-\(\)]+\z/)
  end

  # Class methods
  class_methods do
    def validate_email(field)
      validate "valid_#{field}".to_sym
      
      define_method "valid_#{field}" do
        return if send(field).blank?
        errors.add(field, 'is not a valid email') unless valid_email?(send(field))
      end
    end

    def validate_phone(field)
      validate "valid_#{field}".to_sym
      
      define_method "valid_#{field}" do
        return if send(field).blank?
        errors.add(field, 'is not a valid phone number') unless valid_phone?(send(field))
      end
    end
  end
end

# Example 4: A concern for serialization
module Serializable
  extend ActiveSupport::Concern

  included do
    # Class-level configuration
    class_attribute :serializable_attributes, default: []
    class_attribute :serialization_format, default: :json
  end

  # Instance methods
  def to_serializable_hash
    serializable_attributes.each_with_object({}) do |attr, hash|
      hash[attr] = send(attr)
    end
  end

  def to_json(options = {})
    to_serializable_hash.to_json(options)
  end

  # Class methods
  class_methods do
    def serializes(*attributes)
      self.serializable_attributes = attributes
    end

    def serialization_format(format)
      self.serialization_format = format
    end
  end
end

# =============================================================================
# COMPLEX CONCERNS - Real-World Patterns
# =============================================================================

puts "\n\n🏗️ COMPLEX CONCERNS - Real-World Patterns"
puts "-" * 30

# Example 5: A concern for API rate limiting
module RateLimitable
  extend ActiveSupport::Concern

  included do
    class_attribute :rate_limit_requests, default: 100
    class_attribute :rate_limit_window, default: 1.hour
    class_attribute :rate_limit_key, default: -> { "#{name.underscore}_rate_limit" }
  end

  # Instance methods
  def rate_limit_exceeded?
    current_requests >= self.class.rate_limit_requests
  end

  def current_requests
    Rails.cache.read(rate_limit_cache_key) || 0
  end

  def increment_rate_limit
    Rails.cache.increment(rate_limit_cache_key, 1, expires_in: self.class.rate_limit_window)
  end

  def reset_rate_limit
    Rails.cache.delete(rate_limit_cache_key)
  end

  private

  def rate_limit_cache_key
    "#{self.class.rate_limit_key}/#{rate_limit_identifier}"
  end

  def rate_limit_identifier
    # Override in including class
    id
  end

  # Class methods
  class_methods do
    def rate_limit(requests, window = 1.hour)
      self.rate_limit_requests = requests
      self.rate_limit_window = window
    end

    def rate_limit_key(key)
      self.rate_limit_key = key
    end
  end
end

# Example 6: A concern for soft deletion
module SoftDeletable
  extend ActiveSupport::Concern

  included do
    # Class-level configuration
    class_attribute :soft_delete_column, default: :deleted_at
    class_attribute :soft_delete_scope, default: -> { where(deleted_at: nil) }
    
    # Default scopes
    default_scope { where(deleted_at: nil) } if respond_to?(:default_scope)
  end

  # Instance methods
  def soft_delete!
    update_column(self.class.soft_delete_column, Time.current)
  end

  def soft_deleted?
    send(self.class.soft_delete_column).present?
  end

  def restore!
    update_column(self.class.soft_delete_column, nil)
  end

  # Class methods
  class_methods do
    def soft_delete_column(column)
      self.soft_delete_column = column
    end

    def with_deleted
      unscoped
    end

    def only_deleted
      unscoped.where.not(self.soft_delete_column => nil)
    end
  end
end

# Example 7: A concern for versioning
module Versionable
  extend ActiveSupport::Concern

  included do
    class_attribute :version_column, default: :version
    class_attribute :version_scope, default: -> { order(:version) }
  end

  # Instance methods
  def current_version?
    version == self.class.maximum(version_column)
  end

  def next_version
    self.class.where('version > ?', version).order(:version).first
  end

  def previous_version
    self.class.where('version < ?', version).order(version: :desc).first
  end

  def version_history
    self.class.where.not(id: id).order(:version)
  end

  # Class methods
  class_methods do
    def version_column(column)
      self.version_column = column
    end

    def current_versions
      where(version: maximum(version_column))
    end

    def version_at(version_number)
      where(version: version_number)
    end
  end
end

# =============================================================================
# ELEGANT MODULE PATTERNS
# =============================================================================

puts "\n\n✨ ELEGANT MODULE PATTERNS"
puts "-" * 30

# Example 8: A module for configuration
module Configurable
  extend ActiveSupport::Concern

  included do
    class_attribute :configuration, default: {}
  end

  # Instance methods
  def configure(key, value)
    self.class.configuration = self.class.configuration.merge(key => value)
  end

  def configuration_value(key)
    self.class.configuration[key]
  end

  # Class methods
  class_methods do
    def config(key, value = nil)
      if value
        self.configuration = configuration.merge(key => value)
      else
        configuration[key]
      end
    end

    def configure(&block)
      yield(self) if block_given?
    end
  end
end

# Example 9: A module for callbacks
module Callbackable
  extend ActiveSupport::Concern

  included do
    class_attribute :callbacks, default: {}
  end

  # Instance methods
  def trigger_callback(event, *args)
    callbacks = self.class.callbacks[event] || []
    callbacks.each { |callback| send(callback, *args) }
  end

  # Class methods
  class_methods do
    def on(event, method_name)
      self.callbacks = callbacks.merge(event => (callbacks[event] || []) << method_name)
    end

    def trigger(event, *args)
      all.each { |instance| instance.trigger_callback(event, *args) }
    end
  end
end

# Example 10: A module for delegation
module Delegatable
  extend ActiveSupport::Concern

  included do
    class_attribute :delegations, default: {}
  end

  # Instance methods
  def delegate_to(association, *methods)
    methods.each do |method|
      define_method(method) do |*args, &block|
        send(association).send(method, *args, &block)
      end
    end
  end

  # Class methods
  class_methods do
    def delegate_to(association, *methods)
      methods.each do |method|
        define_method(method) do |*args, &block|
          send(association).send(method, *args, &block)
        end
      end
    end
  end
end

# =============================================================================
# DEMONSTRATION - Using Our Concerns
# =============================================================================

puts "\n\n🎭 DEMONSTRATION - Using Our Concerns"
puts "-" * 30

# Let's create a simple class that uses our concerns
class User
  include Loggable
  include Cacheable
  include Validatable
  include Serializable
  include RateLimitable
  include SoftDeletable
  include Configurable
  include Callbackable

  attr_accessor :id, :name, :email, :phone, :version, :deleted_at

  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
    @version ||= 1
  end

  # Override rate limit identifier
  def rate_limit_identifier
    email
  end

  # Example methods
  def full_name
    "#{name} (#{email})"
  end

  def profile_data
    { name: name, email: email, phone: phone }
  end
end

# Configure the user class
User.configure do |user|
  user.config(:max_login_attempts, 5)
  user.config(:session_timeout, 30.minutes)
end

# Set up callbacks
User.on(:created, :log_user_creation)
User.on(:updated, :log_user_update)

# Add callback methods
class User
  def log_user_creation
    log("User #{name} was created")
  end

  def log_user_update
    log("User #{name} was updated")
  end
end

# Create a user and demonstrate the concerns
user = User.new(
  name: 'John Doe',
  email: 'john@example.com',
  phone: '+1-555-123-4567'
)

puts "User created: #{user.name}"
puts "  Email valid: #{user.valid_email?(user.email)}"
puts "  Phone valid: #{user.valid_phone?(user.phone)}"
puts "  Cache key: #{user.cache_key}"
puts "  Rate limit exceeded: #{user.rate_limit_exceeded?}"
puts "  Soft deleted: #{user.soft_deleted?}"
puts "  Configuration: #{user.configuration_value(:max_login_attempts)}"

# Demonstrate serialization
user.serializes :name, :email, :phone
puts "  Serialized: #{user.to_json}"

# Demonstrate callbacks
user.trigger_callback(:created)
user.trigger_callback(:updated)

puts "\n\n🎉 ActiveSupport Concern & Module Examples - Where Modularity Meets Elegance!"
puts "These patterns make code more maintainable, reusable, and joyful to work with."