#!/usr/bin/env ruby
# frozen_string_literal: true

# ActiveSupport Notifications & Instrumentation Examples - Observability Elegance
# Following the Rails doctrine: Optimize for programmer happiness and exalt beautiful code
#
# This file demonstrates the most elegant notification and instrumentation
# patterns that ActiveSupport provides for building observable applications.

require 'active_support/all'


puts "📡 ActiveSupport Notifications & Instrumentation Examples - Observability Elegance"
puts "=" * 60

# =============================================================================
# BASIC NOTIFICATIONS - The Foundation of Observability
# =============================================================================

puts "\n🔔 BASIC NOTIFICATIONS - The Foundation of Observability"
puts "-" * 30

# Example 1: Simple notification publishing
puts "Simple notification publishing:"

# Publish a notification
ActiveSupport::Notifications.instrument('user.created', user_id: 123, name: 'John Doe') do
  puts "  Creating user..."
  sleep(0.1) # Simulate work
  puts "  User created successfully!"
end

# Example 2: Notification without a block
ActiveSupport::Notifications.instrument('user.login', user_id: 123, ip: '192.168.1.1')

# Example 3: Notification with custom payload
ActiveSupport::Notifications.instrument('order.placed', {
  order_id: 456,
  customer_id: 123,
  total: 99.99,
  items: ['Product A', 'Product B']
})

# =============================================================================
# NOTIFICATION SUBSCRIBERS - Listening to Events
# =============================================================================

puts "\n\n👂 NOTIFICATION SUBSCRIBERS - Listening to Events"
puts "-" * 30

# Example 4: Simple subscriber
class UserSubscriber
  def self.user_created(event)
    puts "  📧 User created: #{event.payload[:name]} (ID: #{event.payload[:user_id]})"
    puts "  ⏱️  Duration: #{event.duration.round(2)}ms"
  end

  def self.user_login(event)
    puts "  🔐 User login: ID #{event.payload[:user_id]} from #{event.payload[:ip]}"
  end
end

# Subscribe to notifications
ActiveSupport::Notifications.subscribe('user.created', UserSubscriber.method(:user_created))
ActiveSupport::Notifications.subscribe('user.login', UserSubscriber.method(:user_login))

# Trigger notifications
ActiveSupport::Notifications.instrument('user.created', user_id: 124, name: 'Jane Smith') do
  sleep(0.05)
end

ActiveSupport::Notifications.instrument('user.login', user_id: 124, ip: '192.168.1.2')

# =============================================================================
# ADVANCED NOTIFICATION PATTERNS
# =============================================================================

puts "\n\n🔬 ADVANCED NOTIFICATION PATTERNS"
puts "-" * 30

# Example 5: Notification with error handling
class ErrorHandlingSubscriber
  def self.user_action(event)
    begin
      puts "  📊 Processing user action: #{event.name}"
      puts "  📋 Payload: #{event.payload}"
      puts "  ⏱️  Duration: #{event.duration.round(2)}ms"
      
      if event.payload[:error]
        puts "  ❌ Error occurred: #{event.payload[:error]}"
      end
    rescue => e
      puts "  💥 Subscriber error: #{e.message}"
    end
  end
end

ActiveSupport::Notifications.subscribe('user.action', ErrorHandlingSubscriber.method(:user_action))

# Trigger notification with error
ActiveSupport::Notifications.instrument('user.action', {
  action: 'update_profile',
  user_id: 125,
  error: 'Validation failed'
}) do
  sleep(0.02)
end

# Example 6: Conditional notifications
class ConditionalSubscriber
  def self.user_activity(event)
    return unless event.payload[:user_id] > 100
    
    puts "  🎯 High-value user activity: #{event.payload[:action]}"
    puts "  👤 User ID: #{event.payload[:user_id]}"
  end
end

ActiveSupport::Notifications.subscribe('user.activity', ConditionalSubscriber.method(:user_activity))

# Trigger conditional notifications
ActiveSupport::Notifications.instrument('user.activity', user_id: 50, action: 'view_page')
ActiveSupport::Notifications.instrument('user.activity', user_id: 150, action: 'purchase')

# =============================================================================
# NOTIFICATION FILTERING - Smart Event Handling
# =============================================================================

puts "\n\n🔍 NOTIFICATION FILTERING - Smart Event Handling"
puts "-" * 30

# Example 7: Pattern-based filtering
class PatternSubscriber
  def self.handle_user_events(event)
    case event.name
    when /user\.created/
      puts "  🆕 User created: #{event.payload[:name]}"
    when /user\.updated/
      puts "  ✏️  User updated: #{event.payload[:name]}"
    when /user\.deleted/
      puts "  🗑️  User deleted: #{event.payload[:user_id]}"
    end
  end
end

ActiveSupport::Notifications.subscribe(/user\./, PatternSubscriber.method(:handle_user_events))

# Trigger pattern-based notifications
ActiveSupport::Notifications.instrument('user.created', name: 'Alice')
ActiveSupport::Notifications.instrument('user.updated', name: 'Bob')
ActiveSupport::Notifications.instrument('user.deleted', user_id: 999)

# Example 8: Payload-based filtering
class PayloadFilterSubscriber
  def self.handle_high_value_orders(event)
    return unless event.payload[:total] && event.payload[:total] > 100
    
    puts "  💰 High-value order: $#{event.payload[:total]}"
    puts "  🛒 Items: #{event.payload[:items]&.join(', ')}"
  end
end

ActiveSupport::Notifications.subscribe('order.placed', PayloadFilterSubscriber.method(:handle_high_value_orders))

# Trigger payload-based notifications
ActiveSupport::Notifications.instrument('order.placed', total: 50.00, items: ['Product A'])
ActiveSupport::Notifications.instrument('order.placed', total: 150.00, items: ['Product B', 'Product C'])

# =============================================================================
# INSTRUMENTATION - Performance Monitoring
# =============================================================================

puts "\n\n⏱️ INSTRUMENTATION - Performance Monitoring"
puts "-" * 30

# Example 9: Performance monitoring subscriber
class PerformanceSubscriber
  def self.monitor_performance(event)
    duration = event.duration
    name = event.name
    
    if duration > 1000 # More than 1 second
      puts "  🐌 SLOW: #{name} took #{duration.round(2)}ms"
    elsif duration > 100 # More than 100ms
      puts "  ⚠️  MEDIUM: #{name} took #{duration.round(2)}ms"
    else
      puts "  ✅ FAST: #{name} took #{duration.round(2)}ms"
    end
  end
end

ActiveSupport::Notifications.subscribe(/.*/, PerformanceSubscriber.method(:monitor_performance))

# Example 10: Database query monitoring
class DatabaseSubscriber
  def self.monitor_queries(event)
    return unless event.name == 'sql.active_record'
    
    sql = event.payload[:sql]
    duration = event.duration
    
    if duration > 100
      puts "  🐌 Slow query (#{duration.round(2)}ms): #{sql[0..100]}..."
    end
  end
end

ActiveSupport::Notifications.subscribe('sql.active_record', DatabaseSubscriber.method(:monitor_queries))

# Simulate database queries
ActiveSupport::Notifications.instrument('sql.active_record', sql: 'SELECT * FROM users WHERE id = 1') do
  sleep(0.05)
end

ActiveSupport::Notifications.instrument('sql.active_record', sql: 'SELECT * FROM users JOIN orders ON users.id = orders.user_id WHERE users.created_at > ?') do
  sleep(0.15)
end

# =============================================================================
# CUSTOM INSTRUMENTATION - Building Your Own
# =============================================================================

puts "\n\n🛠️ CUSTOM INSTRUMENTATION - Building Your Own"
puts "-" * 30

# Example 11: Custom instrumentation module
module CustomInstrumentation
  def self.instrument(name, payload = {})
    ActiveSupport::Notifications.instrument(name, payload) do
      yield if block_given?
    end
  end

  def self.instrument_method(klass, method_name, event_name = nil)
    event_name ||= "#{klass.name.underscore}.#{method_name}"
    
    klass.class_eval do
      alias_method "#{method_name}_without_instrumentation", method_name
      
      define_method method_name do |*args, &block|
        CustomInstrumentation.instrument(event_name, {
          class: self.class.name,
          method: method_name,
          args: args
        }) do
          send("#{method_name}_without_instrumentation", *args, &block)
        end
      end
    end
  end
end

# Example 12: Instrument a class method
class UserService
  def self.create_user(name, email)
    puts "  Creating user: #{name} (#{email})"
    sleep(0.1)
    { id: rand(1000), name: name, email: email }
  end
end

# Instrument the method
CustomInstrumentation.instrument_method(UserService, :create_user, 'user_service.create_user')

# Subscribe to the instrumented method
ActiveSupport::Notifications.subscribe('user_service.create_user') do |event|
  puts "  📊 UserService.create_user called"
  puts "  📋 Args: #{event.payload[:args]}"
  puts "  ⏱️  Duration: #{event.duration.round(2)}ms"
end

# Call the instrumented method
UserService.create_user('John Doe', 'john@example.com')

# =============================================================================
# NOTIFICATION AGGREGATION - Collecting Metrics
# =============================================================================

puts "\n\n📊 NOTIFICATION AGGREGATION - Collecting Metrics"
puts "-" * 30

# Example 13: Metrics collector
class MetricsCollector
  def initialize
    @metrics = Hash.new { |h, k| h[k] = { count: 0, total_duration: 0, min_duration: Float::INFINITY, max_duration: 0 } }
  end

  def collect(event)
    name = event.name
    duration = event.duration
    
    @metrics[name][:count] += 1
    @metrics[name][:total_duration] += duration
    @metrics[name][:min_duration] = [@metrics[name][:min_duration], duration].min
    @metrics[name][:max_duration] = [@metrics[name][:max_duration], duration].max
  end

  def report
    puts "  📊 Metrics Report:"
    @metrics.each do |name, stats|
      avg_duration = stats[:total_duration] / stats[:count]
      puts "    #{name}:"
      puts "      Count: #{stats[:count]}"
      puts "      Avg Duration: #{avg_duration.round(2)}ms"
      puts "      Min Duration: #{stats[:min_duration].round(2)}ms"
      puts "      Max Duration: #{stats[:max_duration].round(2)}ms"
    end
  end
end

# Create metrics collector
metrics_collector = MetricsCollector.new

# Subscribe to all events
ActiveSupport::Notifications.subscribe(/.*/) do |event|
  metrics_collector.collect(event)
end

# Generate some events
5.times do |i|
  ActiveSupport::Notifications.instrument('test.event', iteration: i) do
    sleep(rand(0.01..0.1))
  end
end

# Report metrics
metrics_collector.report

# =============================================================================
# NOTIFICATION CHAINING - Event Pipelines
# =============================================================================

puts "\n\n🔗 NOTIFICATION CHAINING - Event Pipelines"
puts "-" * 30

# Example 14: Event chain processor
class EventChainProcessor
  def self.process_user_registration(event)
    puts "  🔗 Processing user registration chain..."
    
    # Step 1: Send welcome email
    ActiveSupport::Notifications.instrument('email.welcome', user_id: event.payload[:user_id]) do
      puts "    📧 Sending welcome email..."
      sleep(0.05)
    end
    
    # Step 2: Create user profile
    ActiveSupport::Notifications.instrument('profile.create', user_id: event.payload[:user_id]) do
      puts "    👤 Creating user profile..."
      sleep(0.03)
    end
    
    # Step 3: Set up notifications
    ActiveSupport::Notifications.instrument('notifications.setup', user_id: event.payload[:user_id]) do
      puts "    🔔 Setting up notifications..."
      sleep(0.02)
    end
  end
end

# Subscribe to the chain starter
ActiveSupport::Notifications.subscribe('user.registration', EventChainProcessor.method(:process_user_registration))

# Subscribe to individual chain events
ActiveSupport::Notifications.subscribe('email.welcome') do |event|
  puts "  📧 Welcome email sent to user #{event.payload[:user_id]}"
end

ActiveSupport::Notifications.subscribe('profile.create') do |event|
  puts "  👤 Profile created for user #{event.payload[:user_id]}"
end

ActiveSupport::Notifications.subscribe('notifications.setup') do |event|
  puts "  🔔 Notifications set up for user #{event.payload[:user_id]}"
end

# Trigger the chain
ActiveSupport::Notifications.instrument('user.registration', user_id: 200, name: 'Chain User')

# =============================================================================
# DEMONSTRATION - Real-World Notification System
# =============================================================================

puts "\n\n🎭 DEMONSTRATION - Real-World Notification System"
puts "-" * 30

# Example 15: E-commerce notification system
class EcommerceNotificationSystem
  def self.setup
    # Order processing notifications
    ActiveSupport::Notifications.subscribe('order.created') do |event|
      puts "  🛒 Order #{event.payload[:order_id]} created"
      puts "  💰 Total: $#{event.payload[:total]}"
    end

    ActiveSupport::Notifications.subscribe('order.paid') do |event|
      puts "  💳 Order #{event.payload[:order_id]} paid"
      puts "  📧 Sending confirmation email..."
    end

    ActiveSupport::Notifications.subscribe('order.shipped') do |event|
      puts "  📦 Order #{event.payload[:order_id]} shipped"
      puts "  📧 Sending tracking email..."
    end

    # Inventory notifications
    ActiveSupport::Notifications.subscribe('inventory.low_stock') do |event|
      puts "  ⚠️  Low stock alert: #{event.payload[:product_name]}"
      puts "  📊 Current stock: #{event.payload[:current_stock]}"
    end

    # Customer notifications
    ActiveSupport::Notifications.subscribe('customer.milestone') do |event|
      puts "  🎉 Customer milestone: #{event.payload[:milestone]}"
      puts "  👤 Customer: #{event.payload[:customer_name]}"
    end
  end
end

# Set up the notification system
EcommerceNotificationSystem.setup

# Simulate e-commerce events
ActiveSupport::Notifications.instrument('order.created', order_id: 1001, total: 149.99)
ActiveSupport::Notifications.instrument('order.paid', order_id: 1001, total: 149.99)
ActiveSupport::Notifications.instrument('order.shipped', order_id: 1001, tracking: 'TRK123456')

ActiveSupport::Notifications.instrument('inventory.low_stock', product_name: 'Widget A', current_stock: 5)
ActiveSupport::Notifications.instrument('customer.milestone', customer_name: 'John Doe', milestone: '100th order')

puts "\n\n🎉 ActiveSupport Notifications & Instrumentation Examples - Where Observability Meets Elegance!"
puts "These patterns make applications observable, debuggable, and maintainable."