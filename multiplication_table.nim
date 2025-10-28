proc printMultiplicationTable(n: int) =
  ## Prints a multiplication table of size n x n
  # Print header
  stdout.write("   |")
  for i in 1..n:
    stdout.write($i)
    stdout.write("   ")
  echo ""
  
  # Print separator
  stdout.write("---+")
  for i in 1..n:
    stdout.write("----")
  echo ""
  
  # Print table rows
  for i in 1..n:
    stdout.write($i)
    stdout.write("  |")
    for j in 1..n:
      let result = i * j
      stdout.write($result)
      stdout.write("   ")
    echo ""

# Example usage
printMultiplicationTable(10)