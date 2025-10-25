#!/usr/bin/env ruby

# Array operations and transformations in Ruby

puts "=== ARRAY BASICS ==="

# Array creation
arr1 = [1, 2, 3, 4, 5]
arr2 = Array.new(5, 0)  # [0, 0, 0, 0, 0]
arr3 = Array(1..10)
arr4 = %w[apple banana cherry]  # Array of strings

puts "arr1: #{arr1.inspect}"
puts "arr2: #{arr2.inspect}"
puts "arr3: #{arr3.inspect}"
puts "arr4: #{arr4.inspect}"

# Array access
puts "\n=== ARRAY ACCESS ==="
numbers = [10, 20, 30, 40, 50]
puts "First element: #{numbers[0]}"
puts "Last element: #{numbers[-1]}"
puts "Second to last: #{numbers[-2]}"
puts "First 3 elements: #{numbers[0..2].inspect}"
puts "Elements 2-4: #{numbers[2..4].inspect}"
puts "First element (using first): #{numbers.first}"
puts "Last element (using last): #{numbers.last}"

# Array modification
puts "\n=== ARRAY MODIFICATION ==="
fruits = ['apple', 'banana']
puts "Original: #{fruits.inspect}"

fruits.push('cherry')  # Add to end
puts "After push: #{fruits.inspect}"

fruits << 'date'  # Shovel operator
puts "After <<: #{fruits.inspect}"

fruits.unshift('apricot')  # Add to beginning
puts "After unshift: #{fruits.inspect}"

popped = fruits.pop  # Remove from end
puts "Popped: #{popped}, Remaining: #{fruits.inspect}"

shifted = fruits.shift  # Remove from beginning
puts "Shifted: #{shifted}, Remaining: #{fruits.inspect}"

# Array iteration
puts "\n=== ARRAY ITERATION ==="
[1, 2, 3, 4, 5].each { |n| print "#{n} " }
puts

[1, 2, 3].each_with_index { |val, idx| puts "Index #{idx}: #{val}" }

# Array transformation
puts "\n=== ARRAY TRANSFORMATION ==="
numbers = [1, 2, 3, 4, 5]

# map - transform each element
squared = numbers.map { |n| n ** 2 }
puts "Squared: #{squared.inspect}"

# select - filter elements
evens = numbers.select { |n| n.even? }
puts "Even numbers: #{evens.inspect}"

# reject - inverse of select
odds = numbers.reject { |n| n.even? }
puts "Odd numbers: #{odds.inspect}"

# reduce - accumulate values
sum = numbers.reduce(0) { |acc, n| acc + n }
puts "Sum: #{sum}"

product = numbers.reduce(1) { |acc, n| acc * n }
puts "Product: #{product}"

# Using symbols with reduce
sum2 = numbers.reduce(:+)
puts "Sum using symbol: #{sum2}"

# Array searching
puts "\n=== ARRAY SEARCHING ==="
fruits = %w[apple banana cherry date elderberry]

puts "Include 'banana': #{fruits.include?('banana')}"
puts "Index of 'cherry': #{fruits.index('cherry')}"
puts "Find first fruit with 'berry': #{fruits.find { |f| f.include?('berry') }}"
puts "Find all fruits with 'e': #{fruits.select { |f| f.include?('e') }.inspect}"
puts "Any fruit starts with 'a': #{fruits.any? { |f| f.start_with?('a') }}"
puts "All fruits have vowels: #{fruits.all? { |f| f.match?(/[aeiou]/) }}"

# Array sorting
puts "\n=== ARRAY SORTING ==="
unsorted = [5, 2, 8, 1, 9, 3]
puts "Original: #{unsorted.inspect}"
puts "Sorted: #{unsorted.sort.inspect}"
puts "Reverse sorted: #{unsorted.sort.reverse.inspect}"
puts "Original unchanged: #{unsorted.inspect}"

# Sort with block
words = %w[ruby python javascript go rust]
by_length = words.sort_by { |w| w.length }
puts "Sorted by length: #{by_length.inspect}"

# Array set operations
puts "\n=== ARRAY SET OPERATIONS ==="
a = [1, 2, 3, 4, 5]
b = [4, 5, 6, 7, 8]

puts "Union (a | b): #{(a | b).inspect}"
puts "Intersection (a & b): #{(a & b).inspect}"
puts "Difference (a - b): #{(a - b).inspect}"

# Array flattening
puts "\n=== ARRAY FLATTENING ==="
nested = [[1, 2], [3, 4], [5, 6]]
puts "Nested: #{nested.inspect}"
puts "Flattened: #{nested.flatten.inspect}"

deeply_nested = [1, [2, [3, [4, 5]]]]
puts "Deeply nested: #{deeply_nested.inspect}"
puts "Flatten level 1: #{deeply_nested.flatten(1).inspect}"
puts "Flatten all: #{deeply_nested.flatten.inspect}"

# Array uniqueness
puts "\n=== ARRAY UNIQUENESS ==="
duplicates = [1, 2, 2, 3, 3, 3, 4, 4, 4, 4]
puts "With duplicates: #{duplicates.inspect}"
puts "Unique: #{duplicates.uniq.inspect}"

# Array combining
puts "\n=== ARRAY COMBINING ==="
arr1 = [1, 2, 3]
arr2 = [4, 5, 6]
puts "Concat: #{(arr1 + arr2).inspect}"
puts "Zip: #{arr1.zip(arr2).inspect}"

names = %w[Alice Bob Charlie]
ages = [25, 30, 35]
combined = names.zip(ages)
puts "Names with ages: #{combined.inspect}"

# Array to hash
hash = Hash[combined]
puts "As hash: #{hash.inspect}"

# Array slicing
puts "\n=== ARRAY SLICING ==="
letters = ('a'..'z').to_a
puts "First 5: #{letters.take(5).inspect}"
puts "Last 5: #{letters.last(5).inspect}"
puts "Drop first 3: #{letters.drop(3).take(5).inspect}"

# Array sampling
puts "\n=== ARRAY SAMPLING ==="
numbers = (1..10).to_a
puts "Random element: #{numbers.sample}"
puts "Random 3 elements: #{numbers.sample(3).inspect}"
puts "Shuffled: #{numbers.shuffle.inspect}"

# Array chunking
puts "\n=== ARRAY CHUNKING ==="
numbers = (1..10).to_a
chunks = numbers.each_slice(3).to_a
puts "In chunks of 3: #{chunks.inspect}"

# Common array patterns
puts "\n=== COMMON PATTERNS ==="

# Partition - split into two arrays
numbers = (1..10).to_a
evens, odds = numbers.partition(&:even?)
puts "Evens: #{evens.inspect}"
puts "Odds: #{odds.inspect}"

# Group by
words = %w[cat dog elephant lion tiger bear]
by_length = words.group_by(&:length)
puts "Grouped by length: #{by_length.inspect}"

# Tally - count occurrences
votes = %w[red blue red green blue red blue]
puts "Vote count: #{votes.tally.inspect}"

# Compact - remove nil values
with_nils = [1, nil, 2, nil, 3]
puts "With nils: #{with_nils.inspect}"
puts "Compact: #{with_nils.compact.inspect}"

# Range to array
puts "\n=== RANGE TO ARRAY ==="
puts "1 to 10: #{(1..10).to_a.inspect}"
puts "a to e: #{('a'..'e').to_a.inspect}"

# Array checking
puts "\n=== ARRAY CHECKING ==="
puts "Empty: #{[].empty?}"
puts "Size: #{numbers.size}"
puts "Count of evens: #{numbers.count(&:even?)}"
