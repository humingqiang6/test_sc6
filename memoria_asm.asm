section .data
    ; Dados a serem armazenados na memória
    mensagem db 'Hello from Assembly!', 0xA, 0x0
    tamanho_msg equ $ - mensagem

    ; Template para nome do arquivo (nome aleatório)
    template_name db 'file_XXXXXX.txt', 0xA, 0x0
    template_len equ $ - template_name

section .bss
    buffer resb 1024        ; Buffer para ler o conteúdo da memória
    fd resd 1              ; Descritor de arquivo
    random_name resb 20    ; Nome aleatório gerado

section .text
    global _start

_start:
    ; 1. Acessar memória e copiar dados para buffer
    mov esi, mensagem       ; Endereço da mensagem
    mov edi, buffer         ; Destino no buffer
    mov ecx, tamanho_msg    ; Quantidade de bytes
    rep movsb               ; Copiar byte por byte

    ; 2. Gerar nome aleatório usando mktemp
    mov eax, 38             ; syscall: sys_mkdir (usando como exemplo, mas vamos usar outro método)
    
    ; Vamos usar uma abordagem diferente: gerar nome baseado em timestamp
    mov eax, 13             ; syscall: sys_time
    xor ebx, ebx            ; EBX = 0
    int 0x80                ; Chamar kernel
    
    ; Converter timestamp para string e usar como parte do nome
    mov [random_name], eax  ; Salvar timestamp
    
    ; Criar nome do arquivo (primeiros 8 dígitos do timestamp)
    lea esi, [random_name]  
    lea edi, [random_name]
    
    ; Adicionar prefixo e extensão
    mov byte [random_name], 'f'
    mov byte [random_name+1], 'i'
    mov byte [random_name+2], 'l'
    mov byte [random_name+3], 'e'
    mov byte [random_name+4], '_'
    
    ; Converter número para string (simplificado)
    mov eax, [random_name+5]
    add eax, 30h            ; Converter para caractere ASCII
    mov [random_name+5], al
    
    mov byte [random_name+6], '.'
    mov byte [random_name+7], 't'
    mov byte [random_name+8], 'x'
    mov byte [random_name+9], 't'
    mov byte [random_name+10], 0  ; Terminador nulo
    
    ; 3. Abrir arquivo para escrita
    mov eax, 5              ; syscall: sys_open
    mov ebx, random_name    ; Nome do arquivo
    mov ecx, 0x441          ; O_WRONLY | O_CREAT | O_TRUNC
    mov edx, 0644o          ; Permissões rw-r--r--
    int 0x80                ; Chamar kernel
    
    mov [fd], eax           ; Salvar descritor de arquivo
    
    ; 4. Escrever dados no arquivo
    mov eax, 4              ; syscall: sys_write
    mov ebx, [fd]           ; Descritor de arquivo
    mov ecx, buffer         ; Buffer com dados
    mov edx, tamanho_msg    ; Tamanho dos dados
    int 0x80                ; Chamar kernel
    
    ; 5. Fechar arquivo
    mov eax, 6              ; syscall: sys_close
    mov ebx, [fd]           ; Descritor de arquivo
    int 0x80                ; Chamar kernel
    
    ; 6. Exibir mensagem de sucesso
    mov eax, 4              ; syscall: sys_write
    mov ebx, 1              ; STDOUT_FILENO
    mov ecx, success_msg    ; Mensagem
    mov edx, success_len    ; Tamanho
    int 0x80                ; Chamar kernel
    
    ; 7. Sair do programa
    mov eax, 1              ; syscall: sys_exit
    xor ebx, ebx            ; Exit code 0
    int 0x80                ; Chamar kernel

section .data
success_msg db "Dados salvos com sucesso!", 0xA, 0x0
success_len equ $ - success_msg