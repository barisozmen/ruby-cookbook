#!/usr/bin/env ruby

# Enumerable methods in Ruby

puts "=== MAP ==="

numbers = [1, 2, 3, 4, 5]
squared = numbers.map { |n| n ** 2 }
puts "Squared: #{squared.inspect}"

# Map with index
with_index = numbers.map.with_index { |n, i| "#{i}: #{n}" }
puts "With index: #{with_index.inspect}"

puts "\n=== SELECT / FILTER ==="

evens = numbers.select { |n| n.even? }
puts "Evens: #{evens.inspect}"

odds = numbers.select(&:odd?)
puts "Odds: #{odds.inspect}"

# Filter with index
filtered = numbers.select.with_index { |n, i| i.even? }
puts "Elements at even indices: #{filtered.inspect}"

puts "\n=== REJECT ==="

not_evens = numbers.reject { |n| n.even? }
puts "Not evens: #{not_evens.inspect}"

puts "\n=== REDUCE / INJECT ==="

sum = numbers.reduce(0) { |acc, n| acc + n }
puts "Sum: #{sum}"

product = numbers.reduce(1, :*)
puts "Product: #{product}"

# Reduce without initial value
sum2 = numbers.reduce(:+)
puts "Sum without initial: #{sum2}"

# Complex reduce
word_counts = ['apple', 'banana', 'apple', 'cherry', 'banana', 'apple']
counts = word_counts.reduce(Hash.new(0)) { |h, w| h[w] += 1; h }
puts "Word counts: #{counts.inspect}"

puts "\n=== FIND / DETECT ==="

first_even = numbers.find { |n| n.even? }
puts "First even: #{first_even}"

first_gt_3 = numbers.find { |n| n > 3 }
puts "First > 3: #{first_gt_3}"

puts "\n=== FIND_ALL ==="

all_evens = numbers.find_all(&:even?)
puts "All evens: #{all_evens.inspect}"

puts "\n=== ANY? / ALL? / NONE? ==="

puts "Any even?: #{numbers.any?(&:even?)}"
puts "All positive?: #{numbers.all? { |n| n > 0 }}"
puts "None negative?: #{numbers.none? { |n| n < 0 }}"
puts "Any > 10?: #{numbers.any? { |n| n > 10 }}"

puts "\n=== INCLUDE? ==="

puts "Includes 3?: #{numbers.include?(3)}"
puts "Includes 10?: #{numbers.include?(10)}"

puts "\n=== COUNT ==="

puts "Total count: #{numbers.count}"
puts "Count evens: #{numbers.count(&:even?)}"
puts "Count > 2: #{numbers.count { |n| n > 2 }}"

puts "\n=== SORT / SORT_BY ==="

unsorted = [3, 1, 4, 1, 5, 9, 2, 6]
puts "Sorted: #{unsorted.sort.inspect}"
puts "Reverse sorted: #{unsorted.sort.reverse.inspect}"

words = ['ruby', 'python', 'go', 'javascript']
by_length = words.sort_by(&:length)
puts "Sorted by length: #{by_length.inspect}"

puts "\n=== GROUP_BY ==="

grouped = numbers.group_by { |n| n.even? ? :even : :odd }
puts "Grouped by even/odd: #{grouped.inspect}"

words_by_length = words.group_by(&:length)
puts "Words by length: #{words_by_length.inspect}"

puts "\n=== PARTITION ==="

evens, odds = numbers.partition(&:even?)
puts "Evens: #{evens.inspect}"
puts "Odds: #{odds.inspect}"

puts "\n=== TAKE / DROP ==="

puts "Take 3: #{numbers.take(3).inspect}"
puts "Drop 3: #{numbers.drop(3).inspect}"
puts "Take while < 4: #{numbers.take_while { |n| n < 4 }.inspect}"
puts "Drop while < 4: #{numbers.drop_while { |n| n < 4 }.inspect}"

puts "\n=== FIRST / LAST ==="

puts "First: #{numbers.first}"
puts "First 3: #{numbers.first(3).inspect}"
puts "Last: #{numbers.last}"
puts "Last 2: #{numbers.last(2).inspect}"

puts "\n=== MIN / MAX ==="

puts "Min: #{numbers.min}"
puts "Max: #{numbers.max}"
puts "Min 3: #{numbers.min(3).inspect}"
puts "Max 2: #{numbers.max(2).inspect}"

# With block
longest_word = words.max_by(&:length)
puts "Longest word: #{longest_word}"

puts "\n=== MINMAX ==="

min, max = numbers.minmax
puts "Min: #{min}, Max: #{max}"

puts "\n=== SUM ==="

puts "Sum: #{numbers.sum}"
puts "Sum with initial: #{numbers.sum(10)}"
puts "Sum of squares: #{numbers.sum { |n| n ** 2 }}"

puts "\n=== ZIP ==="

letters = ['a', 'b', 'c', 'd', 'e']
zipped = numbers.zip(letters)
puts "Zipped: #{zipped.inspect}"

puts "\n=== EACH_WITH_INDEX ==="

numbers.each_with_index { |n, i| puts "#{i}: #{n}" }

puts "\n=== EACH_WITH_OBJECT ==="

doubled_hash = numbers.each_with_object({}) { |n, h| h[n] = n * 2 }
puts "Doubled hash: #{doubled_hash.inspect}"

puts "\n=== FLAT_MAP ==="

nested = [[1, 2], [3, 4], [5, 6]]
flattened = nested.flat_map { |arr| arr.map { |n| n * 2 } }
puts "Flat mapped: #{flattened.inspect}"

puts "\n=== EACH_CONS ==="

puts "Each consecutive 2:"
numbers.each_cons(2) { |pair| puts pair.inspect }

puts "\n=== EACH_SLICE ==="

puts "Each slice of 2:"
numbers.each_slice(2) { |slice| puts slice.inspect }

puts "\n=== CYCLE ==="

puts "Cycle 2 times:"
[1, 2, 3].cycle(2) { |n| print "#{n} " }
puts

puts "\n=== CHUNK ==="

chunked = numbers.chunk { |n| n.even? }.to_a
puts "Chunked by even/odd: #{chunked.inspect}"

puts "\n=== SLICE_BEFORE / SLICE_AFTER ==="

data = [1, 2, 3, 4, 5, 6, 7, 8, 9]
sliced = data.slice_before { |n| n % 3 == 1 }.to_a
puts "Sliced before n % 3 == 1: #{sliced.inspect}"

puts "\n=== LAZY ENUMERABLES ==="

# Lazy evaluation for infinite sequences
lazy_squares = (1..Float::INFINITY).lazy.map { |n| n ** 2 }
first_10_squares = lazy_squares.take(10).to_a
puts "First 10 squares: #{first_10_squares.inspect}"

# Lazy with select
lazy_evens = (1..1000).lazy.select(&:even?).take(5).to_a
puts "First 5 evens: #{lazy_evens.inspect}"

puts "\n=== TALLY ==="

votes = ['red', 'blue', 'red', 'green', 'blue', 'red', 'blue']
results = votes.tally
puts "Vote results: #{results.inspect}"

puts "\n=== CHAIN METHODS ==="

result = (1..10)
  .select(&:even?)
  .map { |n| n ** 2 }
  .reduce(:+)

puts "Sum of squares of evens: #{result}"

puts "\n=== GREP ==="

mixed = [1, 'hello', 2, 'world', 3, 'ruby']
strings = mixed.grep(String)
puts "Strings: #{strings.inspect}"

numbers_only = mixed.grep(Integer)
puts "Numbers: #{numbers_only.inspect}"

# Grep with pattern
words_with_o = ['hello', 'world', 'ruby', 'code'].grep(/o/)
puts "Words with 'o': #{words_with_o.inspect}"
