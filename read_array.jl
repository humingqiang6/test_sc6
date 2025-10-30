# Read back the serialized array
using Serialization

# Find the file that was created
files = filter(x -> startswith(x, "array_") && endswith(x, ".dat"), readdir("."))
if !isempty(files)
    filename = files[1]
    println("Reading from file: ", filename)
    
    # Read the array back
    array_read = open(filename, "r") do io
        deserialize(io)
    end
    
    println("Read array with dimensions: ", size(array_read))
    println("Array content:")
    display(array_read)
else
    println("No array file found")
end