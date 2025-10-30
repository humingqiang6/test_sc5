section .text
    global add_numbers

; Function to add two integers
; Input: two integers passed as arguments
; Output: sum of the two integers
add_numbers:
    push ebp
    mov ebp, esp
    
    ; Load the two arguments from the stack
    mov eax, [ebp + 8]   ; First argument
    mov ebx, [ebp + 12]  ; Second argument
    
    ; Add the two numbers
    add eax, ebx         ; Result stored in eax
    
    ; Restore stack frame and return
    mov esp, ebp
    pop ebp
    ret