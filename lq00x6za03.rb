# Ruby script to iterate through an array using blocks and print elements

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using each block to iterate through the array:"
elements.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
elements.each_with_index do |element, index|
  puts "\#{index + 1}. \#{element}"
end

puts "\nUsing a block with select to filter elements:"
long_elements = elements.select { |element| element.length > 5 }
puts "Elements with length greater than 5:"
long_elements.each { |element| puts element }

puts "\nUsing map block to transform elements:"
capitalized_elements = elements.map { |element| element.capitalize }
puts "Capitalized elements:"
capitalized_elements.each { |element| puts element }
