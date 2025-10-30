; x86汇编程序：使用寄存器计算和
section .data
    ; 定义数据段中的变量
    val1    dd  15          ; 第一个操作数
    val2    dd  25          ; 第二个操作数
    sum     dd  0           ; 存储结果

section .text
    global _start

_start:
    ; 加载操作数到寄存器
    mov eax, [val1]         ; 将val1加载到EAX
    mov ebx, [val2]         ; 将val2加载到EBX
    
    ; 执行加法运算
    add eax, ebx            ; EAX = EAX + EBX (计算和)
    
    ; 保存结果到内存
    mov [sum], eax          ; 将结果从EAX保存到sum变量
    
    ; 正常退出程序
    mov eax, 1              ; 系统调用号 (sys_exit)
    xor ebx, ebx            ; 退出状态码为0
    int 0x80                ; 调用系统内核