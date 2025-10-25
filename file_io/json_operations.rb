#!/usr/bin/env ruby

require 'json'

# JSON parsing and generation in Ruby

puts "=== JSON BASICS ==="

# Parse JSON string
json_string = '{"name": "Alice", "age": 30, "city": "NYC"}'
data = JSON.parse(json_string)
puts "Parsed data: #{data.inspect}"
puts "Name: #{data['name']}"
puts "Age: #{data['age']}"

# Generate JSON
puts "\n=== GENERATE JSON ==="
person = { name: 'Bob', age: 25, city: 'SF' }
json = JSON.generate(person)
puts "Generated JSON: #{json}"

# Pretty print JSON
puts "\n=== PRETTY JSON ==="
pretty = JSON.pretty_generate(person)
puts "Pretty JSON:\n#{pretty}"

# Parse JSON with symbols
puts "\n=== PARSE WITH SYMBOLS ==="
json_string = '{"name": "Charlie", "age": 35}'
data_symbols = JSON.parse(json_string, symbolize_names: true)
puts "With symbols: #{data_symbols.inspect}"
puts "Name: #{data_symbols[:name]}"

# Parse JSON array
puts "\n=== PARSE JSON ARRAY ==="
json_array = '[1, 2, 3, 4, 5]'
array = JSON.parse(json_array)
puts "Array: #{array.inspect}"

# Complex JSON
puts "\n=== COMPLEX JSON ==="
complex_data = {
  users: [
    { id: 1, name: 'Alice', active: true },
    { id: 2, name: 'Bob', active: false },
    { id: 3, name: 'Charlie', active: true }
  ],
  metadata: {
    total: 3,
    timestamp: Time.now.to_s
  }
}

json = JSON.pretty_generate(complex_data)
puts "Complex JSON:\n#{json}"

# Read JSON from file
puts "\n=== READ JSON FROM FILE ==="
File.write('data.json', JSON.pretty_generate(complex_data))
loaded_data = JSON.parse(File.read('data.json'), symbolize_names: true)
puts "Loaded users count: #{loaded_data[:users].size}"

# Write JSON to file
puts "\n=== WRITE JSON TO FILE ==="
products = [
  { id: 1, name: 'Apple', price: 1.50 },
  { id: 2, name: 'Banana', price: 0.75 },
  { id: 3, name: 'Cherry', price: 2.00 }
]

File.write('products.json', JSON.pretty_generate(products))
puts "Written to products.json"

# Convert hash to JSON
puts "\n=== HASH TO JSON ==="
config = {
  host: 'localhost',
  port: 3000,
  debug: true,
  database: {
    adapter: 'postgresql',
    pool: 5
  }
}

puts "Config as JSON:\n#{JSON.pretty_generate(config)}"

# JSON with custom to_json
puts "\n=== CUSTOM TO_JSON ==="
class Person
  attr_accessor :name, :age, :email

  def initialize(name, age, email)
    @name = name
    @age = age
    @email = email
  end

  def to_json(*args)
    {
      name: @name,
      age: @age,
      email: @email
    }.to_json(*args)
  end
end

person = Person.new('Alice', 30, 'alice@example.com')
puts "Person as JSON: #{person.to_json}"

# Parse JSON with error handling
puts "\n=== ERROR HANDLING ==="
invalid_json = '{"name": "Alice", age: 30}'  # Missing quotes around age
begin
  JSON.parse(invalid_json)
rescue JSON::ParserError => e
  puts "Parse error: #{e.message}"
end

# Safe JSON parsing
data = JSON.parse(invalid_json) rescue { error: 'Invalid JSON' }
puts "Safe parse: #{data.inspect}"

# JSON with nested arrays
puts "\n=== NESTED ARRAYS ==="
matrix = [
  [1, 2, 3],
  [4, 5, 6],
  [7, 8, 9]
]

json = JSON.generate(matrix)
puts "Matrix JSON: #{json}"

parsed_matrix = JSON.parse(json)
puts "Parsed matrix: #{parsed_matrix.inspect}"

# Filter JSON data
puts "\n=== FILTER JSON DATA ==="
users_json = JSON.parse(File.read('data.json'))
active_users = users_json['users'].select { |u| u['active'] }
puts "Active users: #{JSON.pretty_generate(active_users)}"

# Transform JSON data
puts "\n=== TRANSFORM JSON DATA ==="
products_json = JSON.parse(File.read('products.json'))
discounted = products_json.map do |product|
  product.merge('price' => product['price'] * 0.9)
end
puts "Discounted products:\n#{JSON.pretty_generate(discounted)}"

# JSON streaming (for large files)
puts "\n=== JSON STREAMING ==="
large_data = { items: (1..1000).map { |i| { id: i, value: rand(100) } } }
File.write('large.json', JSON.generate(large_data))

# Process in chunks
data = JSON.parse(File.read('large.json'))
sum = data['items'].sum { |item| item['value'] }
puts "Sum of 1000 items: #{sum}"

# Merge JSON files
puts "\n=== MERGE JSON ==="
file1_data = { users: ['Alice', 'Bob'], count: 2 }
file2_data = { users: ['Charlie', 'Diana'], count: 2 }

File.write('file1.json', JSON.generate(file1_data))
File.write('file2.json', JSON.generate(file2_data))

data1 = JSON.parse(File.read('file1.json'))
data2 = JSON.parse(File.read('file2.json'))

merged = {
  users: data1['users'] + data2['users'],
  count: data1['count'] + data2['count']
}

puts "Merged JSON:\n#{JSON.pretty_generate(merged)}"

# JSON schema validation (basic)
puts "\n=== BASIC VALIDATION ==="
def validate_user(data)
  required_keys = ['name', 'age', 'email']
  required_keys.all? { |key| data.key?(key) }
end

valid_user = { 'name' => 'Alice', 'age' => 30, 'email' => 'alice@example.com' }
invalid_user = { 'name' => 'Bob', 'age' => 25 }

puts "Valid user: #{validate_user(valid_user)}"
puts "Invalid user: #{validate_user(invalid_user)}"

# JSON with dates
puts "\n=== JSON WITH DATES ==="
event = {
  name: 'Conference',
  date: Time.now,
  participants: 100
}

# Time objects need to be converted
json_with_date = JSON.generate(
  event.merge(date: event[:date].iso8601)
)
puts "Event JSON: #{json_with_date}"

# Parse dates back
parsed = JSON.parse(json_with_date)
parsed['date'] = Time.parse(parsed['date'])
puts "Parsed date: #{parsed['date']}"

# Compact JSON (no whitespace)
puts "\n=== COMPACT VS PRETTY ==="
data = { a: 1, b: 2, c: [3, 4, 5] }
puts "Compact: #{JSON.generate(data)}"
puts "Pretty:\n#{JSON.pretty_generate(data)}"

# JSON with Unicode
puts "\n=== UNICODE JSON ==="
unicode_data = {
  english: 'Hello',
  japanese: 'こんにちは',
  chinese: '你好',
  emoji: '👋🌍'
}

json = JSON.generate(unicode_data)
puts "Unicode JSON: #{json}"

parsed = JSON.parse(json)
puts "Parsed emoji: #{parsed['emoji']}"

# Convert CSV to JSON
require 'csv'
puts "\n=== CSV TO JSON ==="
csv_data = "Name,Age,City\nAlice,30,NYC\nBob,25,SF\nCharlie,35,LA"
rows = CSV.parse(csv_data, headers: true)
json_array = rows.map(&:to_h)
puts "CSV as JSON:\n#{JSON.pretty_generate(json_array)}"

# JSON API response simulation
puts "\n=== API RESPONSE SIMULATION ==="
api_response = {
  status: 'success',
  data: {
    users: [
      { id: 1, name: 'Alice' },
      { id: 2, name: 'Bob' }
    ]
  },
  meta: {
    total: 2,
    page: 1,
    per_page: 10
  }
}

puts "API Response:\n#{JSON.pretty_generate(api_response)}"

# Extract data from API response
parsed_response = JSON.parse(JSON.generate(api_response), symbolize_names: true)
if parsed_response[:status] == 'success'
  users = parsed_response[:data][:users]
  puts "Users: #{users.map { |u| u[:name] }.join(', ')}"
end

# Cleanup
puts "\n=== CLEANUP ==="
files = %w[data.json products.json large.json file1.json file2.json]
files.each { |f| File.delete(f) if File.exist?(f) }
puts "Cleaned up test files"
