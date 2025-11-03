.section .text
.global add_numbers

# Function: add_numbers
# Parameters: 
#   - %rdi: first number (64-bit integer)
#   - %rsi: second number (64-bit integer)
# Returns: sum of the two numbers in %rax

add_numbers:
    movq    %rdi, %rax    # Move first number to %rax
    addq    %rsi, %rax    # Add second number to %rax
    ret                   # Return with result in %rax

# Alternative version for 32-bit integers
.global add_numbers_32

add_numbers_32:
    movl    %edi, %eax    # Move first number to %eax
    addl    %esi, %eax    # Add second number to %eax
    ret                   # Return with result in %eax