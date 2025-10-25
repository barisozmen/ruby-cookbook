#!/usr/bin/env ruby

# Various ways to read files in Ruby

puts "=== READING ENTIRE FILE ==="

# Create a sample file first
File.write('sample.txt', "Line 1\nLine 2\nLine 3\nLine 4\nLine 5")

# Read entire file as string
content = File.read('sample.txt')
puts "File content:"
puts content

# Read entire file into array of lines
lines = File.readlines('sample.txt')
puts "\nLines array: #{lines.inspect}"

# Read file with block (automatically closes file)
puts "\n=== READ WITH BLOCK ==="
File.open('sample.txt', 'r') do |file|
  puts file.read
end

# Read line by line
puts "\n=== READ LINE BY LINE ==="
File.open('sample.txt', 'r') do |file|
  file.each_line do |line|
    puts "Line: #{line.chomp}"  # chomp removes newline
  end
end

# Alternative: readlines
puts "\n=== READLINES ==="
File.readlines('sample.txt').each_with_index do |line, index|
  puts "#{index + 1}: #{line.chomp}"
end

# Read first N lines
puts "\n=== READ FIRST N LINES ==="
File.open('sample.txt', 'r') do |file|
  3.times do
    puts file.readline.chomp if !file.eof?
  end
end

# Read with gets
puts "\n=== READ WITH GETS ==="
File.open('sample.txt', 'r') do |file|
  while line = file.gets
    puts "Got: #{line.chomp}"
  end
end

# Read in chunks
puts "\n=== READ IN CHUNKS ==="
File.open('sample.txt', 'r') do |file|
  chunk_size = 10
  while chunk = file.read(chunk_size)
    puts "Chunk: #{chunk.inspect}"
    break if file.eof?
  end
end

# Read entire file at once into array
puts "\n=== FOREACH ==="
File.foreach('sample.txt').with_index do |line, index|
  puts "#{index}: #{line.chomp}"
end

# Read binary file
puts "\n=== READ BINARY ==="
File.write('binary.dat', [1, 2, 3, 4, 5].pack('C*'))
binary_content = File.binread('binary.dat')
puts "Binary content: #{binary_content.unpack('C*').inspect}"

# Check file existence
puts "\n=== FILE EXISTENCE ==="
puts "File exists: #{File.exist?('sample.txt')}"
puts "File exists: #{File.exist?('nonexistent.txt')}"

# File information
puts "\n=== FILE INFO ==="
puts "File size: #{File.size('sample.txt')} bytes"
puts "Is file?: #{File.file?('sample.txt')}"
puts "Is directory?: #{File.directory?('sample.txt')}"
puts "Readable?: #{File.readable?('sample.txt')}"
puts "Writable?: #{File.writable?('sample.txt')}"
puts "Executable?: #{File.executable?('sample.txt')}"

# File timestamps
puts "\n=== FILE TIMESTAMPS ==="
puts "Created: #{File.ctime('sample.txt')}"
puts "Modified: #{File.mtime('sample.txt')}"
puts "Accessed: #{File.atime('sample.txt')}"

# File path operations
puts "\n=== FILE PATH OPERATIONS ==="
path = '/usr/local/bin/ruby'
puts "Basename: #{File.basename(path)}"
puts "Dirname: #{File.dirname(path)}"
puts "Extension: #{File.extname(path)}"
puts "Absolute path: #{File.absolute_path('sample.txt')}"
puts "Expand path: #{File.expand_path('~/sample.txt')}"

# Read with encoding
puts "\n=== READ WITH ENCODING ==="
File.write('utf8.txt', 'Hello, 世界!')
content = File.read('utf8.txt', encoding: 'UTF-8')
puts "UTF-8 content: #{content}"

# Safe file reading with error handling
puts "\n=== SAFE FILE READING ==="
begin
  content = File.read('nonexistent.txt')
rescue Errno::ENOENT => e
  puts "Error: #{e.message}"
end

# Read with default value
content = File.read('nonexistent.txt') rescue 'Default content'
puts "Content with fallback: #{content}"

# IO operations
puts "\n=== IO OPERATIONS ==="
IO.write('io_test.txt', 'IO content')
puts "IO read: #{IO.read('io_test.txt')}"

# Read with position
puts "\n=== READ WITH POSITION ==="
File.open('sample.txt', 'r') do |file|
  file.seek(10)  # Move to position 10
  puts "From position 10: #{file.read(5)}"
end

# Rewind file
puts "\n=== REWIND ==="
File.open('sample.txt', 'r') do |file|
  puts "First read: #{file.readline.chomp}"
  file.rewind
  puts "After rewind: #{file.readline.chomp}"
end

# Get file position
puts "\n=== FILE POSITION ==="
File.open('sample.txt', 'r') do |file|
  puts "Position: #{file.pos}"
  file.read(10)
  puts "After reading 10 bytes: #{file.pos}"
end

# Cleanup
File.delete('sample.txt', 'binary.dat', 'utf8.txt', 'io_test.txt')
puts "\n=== Cleaned up test files ==="
