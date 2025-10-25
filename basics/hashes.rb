#!/usr/bin/env ruby

# Hash manipulation and common patterns in Ruby

puts "=== HASH BASICS ==="

# Hash creation
hash1 = { 'name' => 'Alice', 'age' => 30, 'city' => 'NYC' }
hash2 = { name: 'Bob', age: 25, city: 'SF' }  # Symbol keys
hash3 = Hash.new  # Empty hash
hash4 = Hash.new(0)  # Default value of 0

puts "String keys: #{hash1.inspect}"
puts "Symbol keys: #{hash2.inspect}"
puts "Empty hash: #{hash3.inspect}"

# Hash access
puts "\n=== HASH ACCESS ==="
person = { name: 'Charlie', age: 35, occupation: 'Developer' }

puts "Name: #{person[:name]}"
puts "Age: #{person[:age]}"
puts "Using fetch: #{person.fetch(:occupation)}"
puts "With default: #{person.fetch(:country, 'Unknown')}"
puts "Using dig: #{person.dig(:name)}"

# Hash modification
puts "\n=== HASH MODIFICATION ==="
user = { name: 'Alice', age: 30 }
puts "Original: #{user.inspect}"

user[:city] = 'NYC'  # Add new key
puts "After adding city: #{user.inspect}"

user[:age] = 31  # Update existing key
puts "After updating age: #{user.inspect}"

deleted = user.delete(:city)  # Remove key
puts "Deleted: #{deleted}, Remaining: #{user.inspect}"

# Hash iteration
puts "\n=== HASH ITERATION ==="
scores = { alice: 95, bob: 87, charlie: 92 }

scores.each { |key, value| puts "#{key}: #{value}" }

scores.each_key { |key| print "#{key} " }
puts

scores.each_value { |value| print "#{value} " }
puts

# Hash transformation
puts "\n=== HASH TRANSFORMATION ==="
prices = { apple: 1.50, banana: 0.75, cherry: 2.00 }

# Transform values
discounted = prices.transform_values { |price| price * 0.9 }
puts "Discounted prices: #{discounted.inspect}"

# Transform keys
string_keys = prices.transform_keys(&:to_s)
puts "String keys: #{string_keys.inspect}"

# Map to array of arrays
pairs = prices.map { |k, v| [k, v * 2] }
puts "Doubled pairs: #{pairs.inspect}"

# Select/reject
puts "\n=== HASH FILTERING ==="
expensive = prices.select { |_, price| price > 1.00 }
puts "Expensive items: #{expensive.inspect}"

cheap = prices.reject { |_, price| price > 1.00 }
puts "Cheap items: #{cheap.inspect}"

# Hash merging
puts "\n=== HASH MERGING ==="
defaults = { theme: 'light', language: 'en', notifications: true }
user_prefs = { theme: 'dark', language: 'es' }

merged = defaults.merge(user_prefs)
puts "Merged (user prefs win): #{merged.inspect}"

# Merge with block
combined = defaults.merge(user_prefs) { |key, old, new| "#{old} -> #{new}" }
puts "Merge with block: #{combined.inspect}"

# Hash key checking
puts "\n=== HASH KEY CHECKING ==="
config = { host: 'localhost', port: 3000, debug: true }

puts "Has key :host? #{config.key?(:host)}"
puts "Has key :timeout? #{config.key?(:timeout)}"
puts "Has value 3000? #{config.value?(3000)}"

# Hash default values
puts "\n=== HASH DEFAULT VALUES ==="

# Default value
counter = Hash.new(0)
counter[:a] += 1
counter[:b] += 2
counter[:a] += 1
puts "Counter: #{counter.inspect}"

# Default block
word_lengths = Hash.new { |hash, key| hash[key] = key.length }
puts "Default block - 'hello' length: #{word_lengths['hello']}"
puts "Word lengths: #{word_lengths.inspect}"

# Nested hashes
puts "\n=== NESTED HASHES ==="
users = {
  alice: {
    age: 30,
    address: {
      city: 'NYC',
      zip: '10001'
    }
  },
  bob: {
    age: 25,
    address: {
      city: 'SF',
      zip: '94102'
    }
  }
}

puts "Alice's city: #{users[:alice][:address][:city]}"
puts "Using dig: #{users.dig(:bob, :address, :zip)}"
puts "Safe dig (returns nil): #{users.dig(:charlie, :address, :city)}"

# Hash to array
puts "\n=== HASH TO ARRAY ==="
person = { name: 'Alice', age: 30, city: 'NYC' }

puts "Keys: #{person.keys.inspect}"
puts "Values: #{person.values.inspect}"
puts "To array: #{person.to_a.inspect}"
puts "Flatten: #{person.flatten.inspect}"

# Hash from array
puts "\n=== HASH FROM ARRAY ==="
pairs = [[:a, 1], [:b, 2], [:c, 3]]
hash = Hash[pairs]
puts "From pairs: #{hash.inspect}"

keys = [:name, :age, :city]
values = ['Alice', 30, 'NYC']
hash2 = Hash[keys.zip(values)]
puts "From zipped arrays: #{hash2.inspect}"

# Hash sorting
puts "\n=== HASH SORTING ==="
unsorted = { z: 26, a: 1, m: 13, d: 4 }
puts "Original: #{unsorted.inspect}"
puts "Sorted by key: #{unsorted.sort.to_h.inspect}"
puts "Sorted by value: #{unsorted.sort_by { |_, v| v }.to_h.inspect}"

# Hash inversion
puts "\n=== HASH INVERSION ==="
original = { a: 1, b: 2, c: 3 }
inverted = original.invert
puts "Original: #{original.inspect}"
puts "Inverted: #{inverted.inspect}"

# Common hash patterns
puts "\n=== COMMON PATTERNS ==="

# Count occurrences
words = %w[apple banana apple cherry banana apple]
counts = words.each_with_object(Hash.new(0)) { |word, hash| hash[word] += 1 }
puts "Word counts: #{counts.inspect}"

# Group by category
products = [
  { name: 'Apple', category: 'Fruit' },
  { name: 'Carrot', category: 'Vegetable' },
  { name: 'Banana', category: 'Fruit' },
  { name: 'Broccoli', category: 'Vegetable' }
]

by_category = products.group_by { |p| p[:category] }
puts "Grouped by category: #{by_category.inspect}"

# Extract subset of hash
puts "\n=== HASH SLICING ==="
user = { name: 'Alice', age: 30, email: 'alice@example.com', password: 'secret' }
public_info = user.slice(:name, :email)
puts "Public info: #{public_info.inspect}"

except_password = user.except(:password)
puts "Without password: #{except_password.inspect}"

# Deep merge (for nested hashes)
puts "\n=== DEEP OPERATIONS ==="
hash_a = { a: { b: 1, c: 2 } }
hash_b = { a: { c: 3, d: 4 } }

# Simple merge (replaces nested hash)
simple_merge = hash_a.merge(hash_b)
puts "Simple merge: #{simple_merge.inspect}"

# Deep merge (merges nested hashes)
deep_merge = hash_a.merge(hash_b) { |_, old, new| old.merge(new) }
puts "Deep merge: #{deep_merge.inspect}"

# Compact - remove nil values
puts "\n=== HASH COMPACT ==="
with_nils = { a: 1, b: nil, c: 3, d: nil, e: 5 }
puts "With nils: #{with_nils.inspect}"
puts "Compacted: #{with_nils.compact.inspect}"

# Symbol vs String keys
puts "\n=== SYMBOL VS STRING KEYS ==="
symbol_hash = { name: 'Alice', age: 30 }
string_hash = { 'name' => 'Bob', 'age' => 25 }

puts "Symbol hash[:name]: #{symbol_hash[:name]}"
puts "String hash['name']: #{string_hash['name']}"

# Convert string keys to symbols
converted = string_hash.transform_keys(&:to_sym)
puts "Converted to symbols: #{converted.inspect}"

# Hash checking
puts "\n=== HASH CHECKING ==="
puts "Empty: #{Hash.new.empty?}"
puts "Size: #{person.size}"
puts "Any age > 25: #{users.any? { |_, data| data[:age] > 25 }}"
