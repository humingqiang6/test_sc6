.section .text
.global add_numbers

# Function: add_numbers
# Parameters: Two integers in registers %rdi and %rsi
# Returns: Sum of the two integers in %rax
add_numbers:
    movq    %rdi, %rax    # Move first parameter to %rax
    addq    %rsi, %rax    # Add second parameter to %rax
    ret                   # Return the sum in %rax