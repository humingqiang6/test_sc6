section .data
    msg db 'Hello', 0

section .text
    global _start

_start:
    ; Write the message to stdout
    mov eax, 4          ; sys_write syscall number
    mov ebx, 1          ; file descriptor (stdout)
    mov ecx, msg        ; pointer to message
    mov edx, 5          ; message length
    int 0x80            ; call kernel

    ; Exit program
    mov eax, 1          ; sys_exit syscall number
    xor ebx, ebx        ; exit status 0
    int 0x80            ; call kernel
