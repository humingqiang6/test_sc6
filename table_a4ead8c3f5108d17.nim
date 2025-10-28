proc printMultiplicationTable(size: int) =
  ## Prints a multiplication table of the given size
  # Print the header row
  stdout.write("   |")
  for i in 1..size:
    stdout.write align($i, 4)
  echo ""
  
  # Print separator line
  stdout.write("---|")
  for i in 1..size:
    stdout.write "----"
  echo ""
  
  # Print each row
  for i in 1..size:
    stdout.write align($i, 3) & "|"
    for j in 1..size:
      stdout.write align($(i * j), 4)
    echo ""

# Example usage
printMultiplicationTable(10)