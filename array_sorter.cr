# Create an array with some elements
array = [5, 2, 8, 1, 9, 3]

# Sort the array
sorted_array = array.sort

# Generate a random filename
random_name = (0...8).map { (65 + rand(26)).chr }.join
filename = "#{random_name}.txt"

# Write the sorted array to the file
File.write(filename, sorted_array.join(", "))

puts "Sorted array [#{sorted_array.join(", ")}] saved to #{filename}"