section .text
    global add_numbers

; Function to add two numbers
; Input: two integers in registers eax and ebx
; Output: sum in register eax
add_numbers:
    add eax, ebx    ; Add ebx to eax
    ret             ; Return with result in eax