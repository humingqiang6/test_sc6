# Haskell Random File Writer

This program reads user input and saves it to a file with a random name.

## How to Run

To compile and run this program, you'll need Haskell GHC installed:

```bash
# Install Haskell
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh

# Source the environment
source ~/.ghcup/env

# Compile the program
ghc Main.hs

# Run the program
./Main
```

## Program Description

The program:
1. Prompts the user for input
2. Reads all input until EOF (Ctrl+D on Unix, Ctrl+Z on Windows)
3. Generates a random filename using current time and a random number
4. Saves the input to a file with the generated name
5. Reports the name of the created file

The filename format is: `YYYYMMDD_HHMMSS_randomNumber.txt`