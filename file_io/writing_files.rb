#!/usr/bin/env ruby

# Writing files in Ruby

puts "=== SIMPLE FILE WRITING ==="

# Write string to file (overwrites existing content)
File.write('output.txt', "Hello, World!\n")
puts "Written to output.txt"
puts "Content: #{File.read('output.txt')}"

# Write with File.open
File.open('output2.txt', 'w') do |file|
  file.write("Line 1\n")
  file.write("Line 2\n")
  file.puts("Line 3")  # puts adds newline automatically
end
puts "Content: #{File.read('output2.txt')}"

# Append to file
puts "\n=== APPENDING TO FILES ==="
File.write('output.txt', "Additional line\n", mode: 'a')
puts "After append: #{File.read('output.txt')}"

# Append with open
File.open('output.txt', 'a') do |file|
  file.puts "Another appended line"
end
puts "After append 2: #{File.read('output.txt')}"

# Write multiple lines
puts "\n=== WRITE MULTIPLE LINES ==="
lines = ["First line", "Second line", "Third line"]
File.write('multi.txt', lines.join("\n"))
puts "Multi-line content:\n#{File.read('multi.txt')}"

# Write array with newlines
File.open('array.txt', 'w') do |file|
  ['Apple', 'Banana', 'Cherry'].each do |item|
    file.puts item
  end
end
puts "Array content:\n#{File.read('array.txt')}"

# Binary write
puts "\n=== BINARY WRITE ==="
data = [1, 2, 3, 4, 5]
File.binwrite('binary.dat', data.pack('C*'))
puts "Binary written, size: #{File.size('binary.dat')} bytes"
puts "Read back: #{File.binread('binary.dat').unpack('C*').inspect}"

# Write with encoding
puts "\n=== WRITE WITH ENCODING ==="
File.write('utf8.txt', 'Hello, 世界!', encoding: 'UTF-8')
puts "UTF-8 content: #{File.read('utf8.txt')}"

# Atomic write (create temp file, then rename)
puts "\n=== ATOMIC WRITE ==="
def atomic_write(filename, content)
  temp_file = "#{filename}.tmp"
  File.write(temp_file, content)
  File.rename(temp_file, filename)
end

atomic_write('atomic.txt', "Atomic content\n")
puts "Atomic write: #{File.read('atomic.txt')}"

# Write with permissions
puts "\n=== WRITE WITH PERMISSIONS ==="
File.write('restricted.txt', 'Secret content')
File.chmod(0600, 'restricted.txt')  # Owner read/write only
puts "File permissions: #{File.stat('restricted.txt').mode.to_s(8)}"

# Create and write to file
puts "\n=== CREATE FILE ==="
File.open('new_file.txt', 'w+') do |file|  # w+ creates and allows read/write
  file.write("Created and written\n")
  file.rewind
  puts "Content: #{file.read}"
end

# Write JSON
require 'json'
puts "\n=== WRITE JSON ==="
data = { name: 'Alice', age: 30, hobbies: ['reading', 'coding'] }
File.write('data.json', JSON.pretty_generate(data))
puts "JSON content:\n#{File.read('data.json')}"

# Write with buffering
puts "\n=== WRITE WITH BUFFERING ==="
File.open('buffered.txt', 'w') do |file|
  file.sync = false  # Enable buffering (default)
  1000.times { |i| file.puts "Line #{i}" }
  file.flush  # Force write buffered content
end
puts "Written 1000 lines with buffering"

# Write to temp file
require 'tempfile'
puts "\n=== TEMP FILE ==="
Tempfile.create('mytemp') do |file|
  file.write("Temporary content\n")
  file.rewind
  puts "Temp file: #{file.path}"
  puts "Content: #{file.read}"
  # File automatically deleted when block exits
end

# File locking
puts "\n=== FILE LOCKING ==="
File.open('locked.txt', 'w') do |file|
  file.flock(File::LOCK_EX)  # Exclusive lock
  file.write("Locked write\n")
  file.flock(File::LOCK_UN)  # Unlock
end
puts "Written with lock"

# Safe file writing with error handling
puts "\n=== SAFE WRITING ==="
begin
  File.write('/root/forbidden.txt', 'content')
rescue Errno::EACCES => e
  puts "Permission denied: #{e.message}"
end

# Ensure directory exists
puts "\n=== ENSURE DIRECTORY ==="
dir = 'nested/deep/directory'
FileUtils.mkdir_p(dir)  # Create nested directories
File.write("#{dir}/file.txt", "Nested file content\n")
puts "Written to nested path"

# Copy file
puts "\n=== COPY FILE ==="
File.write('source.txt', 'Source content')
FileUtils.cp('source.txt', 'destination.txt')
puts "Copied: #{File.read('destination.txt')}"

# Move/Rename file
puts "\n=== MOVE/RENAME FILE ==="
File.write('old_name.txt', 'Content')
File.rename('old_name.txt', 'new_name.txt')
puts "File renamed, exists: #{File.exist?('new_name.txt')}"

# Write CSV
require 'csv'
puts "\n=== WRITE CSV ==="
CSV.open('data.csv', 'w') do |csv|
  csv << ['Name', 'Age', 'City']
  csv << ['Alice', 30, 'NYC']
  csv << ['Bob', 25, 'SF']
  csv << ['Charlie', 35, 'LA']
end
puts "CSV content:\n#{File.read('data.csv')}"

# StringIO (in-memory file)
require 'stringio'
puts "\n=== STRING IO ==="
io = StringIO.new
io.puts "Line 1"
io.puts "Line 2"
io.puts "Line 3"
io.rewind
puts "StringIO content:\n#{io.read}"

# Cleanup
puts "\n=== CLEANUP ==="
files = %w[
  output.txt output2.txt multi.txt array.txt binary.dat utf8.txt
  atomic.txt restricted.txt new_file.txt data.json buffered.txt
  locked.txt source.txt destination.txt new_name.txt data.csv
]
files.each { |f| File.delete(f) if File.exist?(f) }
FileUtils.rm_rf('nested') if Dir.exist?('nested')
puts "Cleaned up test files"
