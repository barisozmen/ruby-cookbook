#!/usr/bin/env ruby

require 'csv'

# CSV reading and writing operations

puts "=== CREATE SAMPLE CSV ==="

# Create a sample CSV file
CSV.open('people.csv', 'w') do |csv|
  csv << ['Name', 'Age', 'City', 'Occupation']
  csv << ['Alice', '30', 'NYC', 'Developer']
  csv << ['Bob', '25', 'SF', 'Designer']
  csv << ['Charlie', '35', 'LA', 'Manager']
  csv << ['Diana', '28', 'Seattle', 'Engineer']
end
puts "Created people.csv"

# Read CSV
puts "\n=== READ CSV ==="
CSV.foreach('people.csv') do |row|
  puts row.inspect
end

# Read CSV with headers
puts "\n=== READ CSV WITH HEADERS ==="
CSV.foreach('people.csv', headers: true) do |row|
  puts "#{row['Name']} is #{row['Age']} years old"
end

# Read entire CSV into memory
puts "\n=== READ ENTIRE CSV ==="
data = CSV.read('people.csv')
puts "Total rows: #{data.size}"
puts "First row: #{data.first.inspect}"

# Read CSV with headers as objects
puts "\n=== READ AS TABLE ==="
table = CSV.table('people.csv')
puts "Headers: #{table.headers.inspect}"
puts "First person: #{table[0].inspect}"
puts "All names: #{table[:name].inspect}"

# Filter CSV data
puts "\n=== FILTER CSV ==="
CSV.foreach('people.csv', headers: true) do |row|
  puts "#{row['Name']} lives in #{row['City']}" if row['Age'].to_i > 27
end

# Transform CSV data
puts "\n=== TRANSFORM CSV ==="
ages = []
CSV.foreach('people.csv', headers: true) do |row|
  ages << row['Age'].to_i
end
puts "Average age: #{ages.sum / ages.size}"

# Write CSV from array
puts "\n=== WRITE CSV FROM ARRAY ==="
data = [
  ['Product', 'Price', 'Quantity'],
  ['Apple', '1.50', '100'],
  ['Banana', '0.75', '150'],
  ['Cherry', '2.00', '75']
]

CSV.open('products.csv', 'w') do |csv|
  data.each { |row| csv << row }
end
puts "Created products.csv"

# Write CSV from hash
puts "\n=== WRITE CSV FROM HASH ==="
users = [
  { name: 'Alice', email: 'alice@example.com', role: 'admin' },
  { name: 'Bob', email: 'bob@example.com', role: 'user' },
  { name: 'Charlie', email: 'charlie@example.com', role: 'user' }
]

CSV.open('users.csv', 'w') do |csv|
  csv << users.first.keys  # Header row
  users.each do |user|
    csv << user.values
  end
end
puts "Created users.csv"

# Generate CSV string
puts "\n=== GENERATE CSV STRING ==="
csv_string = CSV.generate do |csv|
  csv << ['Name', 'Score']
  csv << ['Alice', 95]
  csv << ['Bob', 87]
  csv << ['Charlie', 92]
end
puts "CSV String:\n#{csv_string}"

# Parse CSV string
puts "\n=== PARSE CSV STRING ==="
CSV.parse(csv_string, headers: true) do |row|
  puts "#{row['Name']}: #{row['Score']}"
end

# Custom delimiter
puts "\n=== CUSTOM DELIMITER ==="
tsv_data = "Name\tAge\tCity\nAlice\t30\tNYC\nBob\t25\tSF"
CSV.parse(tsv_data, col_sep: "\t", headers: true) do |row|
  puts "#{row['Name']} - #{row['Age']}"
end

# Custom quote character
puts "\n=== CUSTOM QUOTE CHARACTER ==="
CSV.open('quoted.csv', 'w', quote_char: "'") do |csv|
  csv << ['Name', 'Comment']
  csv << ['Alice', 'Said "hello"']
  csv << ['Bob', 'Said "goodbye"']
end
puts "Content with custom quotes:\n#{File.read('quoted.csv')}"

# Skip blank lines
puts "\n=== SKIP BLANK LINES ==="
File.write('with_blanks.csv', "Name,Age\nAlice,30\n\nBob,25\n\nCharlie,35")
CSV.foreach('with_blanks.csv', headers: true, skip_blanks: true) do |row|
  puts row.to_h.inspect
end

# Convert CSV to JSON
require 'json'
puts "\n=== CSV TO JSON ==="
people = []
CSV.foreach('people.csv', headers: true) do |row|
  people << row.to_h
end
File.write('people.json', JSON.pretty_generate(people))
puts "Converted to JSON:\n#{File.read('people.json')}"

# Convert JSON to CSV
puts "\n=== JSON TO CSV ==="
json_data = JSON.parse(File.read('people.json'))
CSV.open('from_json.csv', 'w') do |csv|
  csv << json_data.first.keys
  json_data.each { |row| csv << row.values }
end
puts "Converted from JSON:\n#{File.read('from_json.csv')}"

# CSV with encoding
puts "\n=== CSV WITH ENCODING ==="
CSV.open('utf8.csv', 'w', encoding: 'UTF-8') do |csv|
  csv << ['Name', 'Greeting']
  csv << ['Alice', 'Hello']
  csv << ['Bob', 'こんにちは']
  csv << ['Charlie', '你好']
end
puts "UTF-8 CSV:\n#{File.read('utf8.csv', encoding: 'UTF-8')}"

# Merge CSV files
puts "\n=== MERGE CSV FILES ==="
CSV.open('merged.csv', 'w') do |output|
  first = true
  ['people.csv', 'from_json.csv'].each do |file|
    CSV.foreach(file, headers: true) do |row|
      output << row.headers if first
      first = false
      output << row.fields
    end
  end
end
puts "Merged CSV files"

# Calculate from CSV
puts "\n=== CALCULATE FROM CSV ==="
total_quantity = 0
CSV.foreach('products.csv', headers: true) do |row|
  total_quantity += row['Quantity'].to_i
end
puts "Total quantity: #{total_quantity}"

# Update CSV
puts "\n=== UPDATE CSV ==="
rows = CSV.read('products.csv')
rows[1][1] = '1.75'  # Update price of first product
CSV.open('products.csv', 'w') do |csv|
  rows.each { |row| csv << row }
end
puts "Updated products.csv:\n#{File.read('products.csv')}"

# CSV with row objects
puts "\n=== CSV ROW OBJECTS ==="
CSV.foreach('people.csv', headers: true) do |row|
  puts "Name: #{row['Name']}, City: #{row['City']}"
  puts "Header-value pairs: #{row.to_h.inspect}"
end

# Handle missing values
puts "\n=== HANDLE MISSING VALUES ==="
CSV.open('incomplete.csv', 'w') do |csv|
  csv << ['Name', 'Age', 'City']
  csv << ['Alice', '30', 'NYC']
  csv << ['Bob', '', 'SF']
  csv << ['Charlie', '35', '']
end

CSV.foreach('incomplete.csv', headers: true) do |row|
  age = row['Age'].to_s.empty? ? 'N/A' : row['Age']
  city = row['City'].to_s.empty? ? 'Unknown' : row['City']
  puts "#{row['Name']}: Age #{age}, City #{city}"
end

# Cleanup
puts "\n=== CLEANUP ==="
files = %w[
  people.csv products.csv users.csv quoted.csv with_blanks.csv
  people.json from_json.csv utf8.csv merged.csv incomplete.csv
]
files.each { |f| File.delete(f) if File.exist?(f) }
puts "Cleaned up test files"
