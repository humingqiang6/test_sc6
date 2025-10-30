import std/strutils
import std/random
import std/os

# Function to format a full name
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Generate a random filename
proc generateRandomFilename(): string =
  const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var filename = "name_"
  for i in 0..7:  # 8 random characters
    filename &= chars[rand(chars.high)]
  filename &= ".txt"
  return filename

# Main procedure
proc main() =
  let firstName = "juan"
  let lastName = "perez"
  let formattedName = formatFullName(firstName, lastName)
  
  let randomFilename = generateRandomFilename()
  let filepath = getCurrentDir() / randomFilename
  
  writeFile(filepath, formattedName)
  echo "Nombre formateado '", formattedName, "' guardado en '", filepath, "'"

main()