#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate and print elements
puts "Using 'each' block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing 'each' block syntax with curly braces:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing 'map' block to transform and print elements:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numeric elements: #{doubled_numbers}"

puts "\nUsing 'select' block to filter elements:"
words = array.select { |item| item.is_a?(String) }
puts "String elements: #{words}"