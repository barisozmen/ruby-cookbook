#!/usr/bin/env ruby
# frozen_string_literal: true

# ActiveSupport Caching & Memoization Examples - Performance Elegance
# Following the Rails doctrine: Optimize for programmer happiness and exalt beautiful code
#
# This file demonstrates the most elegant caching and memoization patterns
# that ActiveSupport provides for building performant applications.

require 'active_support/all'


puts "⚡ ActiveSupport Caching & Memoization Examples - Performance Elegance"
puts "=" * 60

# =============================================================================
# MEMOIZATION - The Art of Smart Caching
# =============================================================================

puts "\n🧠 MEMOIZATION - The Art of Smart Caching"
puts "-" * 30

# Example 1: Basic memoization with memoize
class User
  attr_accessor :id, :name, :email

  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
  end

  # Memoized method - only computed once
  def expensive_calculation
    puts "  Computing expensive calculation for #{name}..."
    sleep(0.1) # Simulate expensive operation
    "#{name} has #{name.length} characters in their name"
  end
  memoize :expensive_calculation

  # Memoized method with parameters
  def expensive_calculation_with_params(prefix, suffix)
    puts "  Computing with params: #{prefix}...#{suffix}"
    sleep(0.1)
    "#{prefix} #{name} #{suffix}"
  end
  memoize :expensive_calculation_with_params

  # Memoized method that can be cleared
  def dynamic_calculation
    puts "  Computing dynamic calculation for #{name}..."
    sleep(0.1)
    "#{name} at #{Time.current}"
  end
  memoize :dynamic_calculation

  # Clear memoization
  def clear_memoization!
    clear_memoization(:dynamic_calculation)
  end
end

# Demonstrate memoization
user = User.new(name: 'John Doe', email: 'john@example.com')

puts "First call to expensive_calculation:"
result1 = user.expensive_calculation
puts "  Result: #{result1}"

puts "\nSecond call to expensive_calculation (should be cached):"
result2 = user.expensive_calculation
puts "  Result: #{result2}"

puts "\nFirst call to expensive_calculation_with_params:"
result3 = user.expensive_calculation_with_params('Hello', 'World')
puts "  Result: #{result3}"

puts "\nSecond call with same params (should be cached):"
result4 = user.expensive_calculation_with_params('Hello', 'World')
puts "  Result: #{result4}"

puts "\nCall with different params (should compute):"
result5 = user.expensive_calculation_with_params('Hi', 'There')
puts "  Result: #{result5}"

# =============================================================================
# ADVANCED MEMOIZATION PATTERNS
# =============================================================================

puts "\n\n🔬 ADVANCED MEMOIZATION PATTERNS"
puts "-" * 30

# Example 2: Conditional memoization
class ConditionalMemoization
  attr_accessor :data, :cache_enabled

  def initialize
    @data = []
    @cache_enabled = true
  end

  def expensive_operation
    puts "  Computing expensive operation..."
    sleep(0.1)
    data.sum
  end

  def expensive_operation_with_condition
    return expensive_operation unless cache_enabled
    memoize(:expensive_operation_with_condition) { expensive_operation }
  end

  def toggle_cache!
    @cache_enabled = !@cache_enabled
    clear_memoization(:expensive_operation_with_condition) if @cache_enabled
  end
end

conditional = ConditionalMemoization.new
conditional.data = [1, 2, 3, 4, 5]

puts "With cache enabled:"
result1 = conditional.expensive_operation_with_condition
puts "  Result: #{result1}"

result2 = conditional.expensive_operation_with_condition
puts "  Result: #{result2} (cached)"

puts "\nDisabling cache:"
conditional.toggle_cache!
result3 = conditional.expensive_operation_with_condition
puts "  Result: #{result3} (not cached)"

# Example 3: Memoization with time-based expiration
class TimeBasedMemoization
  attr_accessor :data

  def initialize
    @data = []
  end

  def expensive_operation_with_ttl
    puts "  Computing expensive operation with TTL..."
    sleep(0.1)
    data.sum
  end

  def memoized_with_ttl
    cache_key = "expensive_operation_#{data.hash}"
    Rails.cache.fetch(cache_key, expires_in: 5.seconds) do
      expensive_operation_with_ttl
    end
  end
end

# =============================================================================
# CACHING PATTERNS - Beyond Memoization
# =============================================================================

puts "\n\n💾 CACHING PATTERNS - Beyond Memoization"
puts "-" * 30

# Example 4: Fragment caching
class FragmentCaching
  def self.cache_fragment(key, &block)
    Rails.cache.fetch("fragment:#{key}", expires_in: 1.hour) do
      block.call
    end
  end

  def self.cache_fragment_with_version(key, version, &block)
    Rails.cache.fetch("fragment:#{key}:#{version}", expires_in: 1.hour) do
      block.call
    end
  end
end

# Example 5: Collection caching
class CollectionCaching
  def self.cache_collection(collection, key_proc, &block)
    collection.map do |item|
      item_key = key_proc.call(item)
      Rails.cache.fetch("collection:#{item_key}", expires_in: 1.hour) do
        block.call(item)
      end
    end
  end
end

# Example 6: Cache versioning
class CacheVersioning
  def self.cache_with_version(key, version, &block)
    Rails.cache.fetch("#{key}:#{version}", expires_in: 1.hour) do
      block.call
    end
  end

  def self.invalidate_version(version)
    # In a real app, you'd use cache tags or version tracking
    puts "Invalidating cache for version: #{version}"
  end
end

# =============================================================================
# ELEGANT CACHING PATTERNS
# =============================================================================

puts "\n\n✨ ELEGANT CACHING PATTERNS"
puts "-" * 30

# Example 7: Cache-aside pattern
class CacheAside
  def self.fetch_or_compute(key, expires_in: 1.hour, &block)
    Rails.cache.fetch(key, expires_in: expires_in) do
      puts "  Cache miss for #{key}, computing..."
      block.call
    end
  end

  def self.fetch_or_compute_with_fallback(key, fallback_key, expires_in: 1.hour, &block)
    Rails.cache.fetch(key, expires_in: expires_in) do
      puts "  Cache miss for #{key}, trying fallback..."
      Rails.cache.fetch(fallback_key, expires_in: expires_in) do
        puts "  Fallback cache miss, computing..."
        block.call
      end
    end
  end
end

# Example 8: Write-through caching
class WriteThroughCache
  def self.write_through(key, value, expires_in: 1.hour)
    # Write to cache
    Rails.cache.write(key, value, expires_in: expires_in)
    # Write to persistent storage
    puts "  Writing to persistent storage: #{key} = #{value}"
    value
  end

  def self.read_through(key, expires_in: 1.hour, &block)
    Rails.cache.fetch(key, expires_in: expires_in) do
      puts "  Cache miss for #{key}, reading from storage..."
      block.call
    end
  end
end

# Example 9: Cache warming
class CacheWarming
  def self.warm_cache(keys, &block)
    keys.each do |key|
      Rails.cache.fetch(key, expires_in: 1.hour) do
        puts "  Warming cache for #{key}..."
        block.call(key)
      end
    end
  end

  def self.warm_cache_async(keys, &block)
    keys.each do |key|
      Thread.new do
        Rails.cache.fetch(key, expires_in: 1.hour) do
          puts "  Warming cache for #{key} (async)..."
          block.call(key)
        end
      end
    end
  end
end

# =============================================================================
# CACHE INVALIDATION PATTERNS
# =============================================================================

puts "\n\n🔄 CACHE INVALIDATION PATTERNS"
puts "-" * 30

# Example 10: Tag-based invalidation
class TagBasedInvalidation
  def self.cache_with_tags(key, tags, expires_in: 1.hour, &block)
    Rails.cache.fetch(key, expires_in: expires_in) do
      block.call
    end
  end

  def self.invalidate_by_tags(tags)
    tags.each do |tag|
      puts "  Invalidating cache for tag: #{tag}"
      # In a real app, you'd use cache tags
    end
  end
end

# Example 11: Dependency-based invalidation
class DependencyInvalidation
  def self.cache_with_dependencies(key, dependencies, expires_in: 1.hour, &block)
    Rails.cache.fetch(key, expires_in: expires_in) do
      block.call
    end
  end

  def self.invalidate_dependencies(dependencies)
    dependencies.each do |dep|
      puts "  Invalidating cache for dependency: #{dep}"
      # In a real app, you'd track and invalidate dependent keys
    end
  end
end

# =============================================================================
# PERFORMANCE MONITORING
# =============================================================================

puts "\n\n📊 PERFORMANCE MONITORING"
puts "-" * 30

# Example 12: Cache performance monitoring
class CachePerformanceMonitoring
  def self.with_cache_monitoring(key, &block)
    start_time = Time.current
    result = block.call
    end_time = Time.current
    
    duration = (end_time - start_time) * 1000 # Convert to milliseconds
    puts "  Cache operation for #{key} took #{duration.round(2)}ms"
    
    result
  end

  def self.cache_hit_rate(hits, misses)
    total = hits + misses
    return 0 if total == 0
    (hits.to_f / total * 100).round(2)
  end
end

# Example 13: Cache statistics
class CacheStatistics
  def self.track_cache_stats
    @stats ||= { hits: 0, misses: 0, total_time: 0 }
  end

  def self.record_hit(duration)
    @stats[:hits] += 1
    @stats[:total_time] += duration
  end

  def self.record_miss(duration)
    @stats[:misses] += 1
    @stats[:total_time] += duration
  end

  def self.stats
    @stats ||= { hits: 0, misses: 0, total_time: 0 }
    {
      hits: @stats[:hits],
      misses: @stats[:misses],
      hit_rate: (@stats[:hits].to_f / (@stats[:hits] + @stats[:misses]) * 100).round(2),
      average_time: @stats[:total_time] / (@stats[:hits] + @stats[:misses])
    }
  end
end

# =============================================================================
# DEMONSTRATION - Real-World Caching
# =============================================================================

puts "\n\n🎭 DEMONSTRATION - Real-World Caching"
puts "-" * 30

# Simulate a Rails cache store
class MockCacheStore
  def initialize
    @store = {}
  end

  def fetch(key, expires_in: nil, &block)
    if @store[key]
      puts "  Cache HIT for #{key}"
      @store[key]
    else
      puts "  Cache MISS for #{key}"
      @store[key] = block.call
    end
  end

  def write(key, value, expires_in: nil)
    @store[key] = value
  end

  def delete(key)
    @store.delete(key)
  end

  def clear
    @store.clear
  end
end

# Set up mock cache
Rails.cache = MockCacheStore.new

# Example 14: User profile caching
class UserProfile
  attr_accessor :id, :name, :email, :last_updated

  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
    @last_updated ||= Time.current
  end

  def cache_key
    "user_profile:#{id}:#{last_updated.to_i}"
  end

  def expensive_profile_data
    puts "  Computing expensive profile data for #{name}..."
    sleep(0.1)
    {
      name: name,
      email: email,
      profile_completeness: calculate_profile_completeness,
      recommendations: generate_recommendations
    }
  end

  private

  def calculate_profile_completeness
    fields = [name, email]
    (fields.count(&:present?) / fields.length.to_f * 100).round
  end

  def generate_recommendations
    ["Complete your profile", "Add a profile picture", "Connect with friends"]
  end
end

# Create user and demonstrate caching
user = UserProfile.new(name: 'Jane Doe', email: 'jane@example.com')

puts "First call to expensive_profile_data:"
profile_data1 = Rails.cache.fetch(user.cache_key, expires_in: 1.hour) do
  user.expensive_profile_data
end
puts "  Result: #{profile_data1}"

puts "\nSecond call (should be cached):"
profile_data2 = Rails.cache.fetch(user.cache_key, expires_in: 1.hour) do
  user.expensive_profile_data
end
puts "  Result: #{profile_data2}"

puts "\n\n🎉 ActiveSupport Caching & Memoization Examples - Where Performance Meets Elegance!"
puts "These patterns make applications faster, more efficient, and more maintainable."