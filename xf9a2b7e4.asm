; x86汇编代码：使用寄存器计算和
section .data
    first_num   dd  30      ; 第一个数字
    second_num  dd  40      ; 第二个数字
    total       dd  0       ; 存储结果

section .bss
    ; 未初始化数据段（如果需要）

section .text
    global _start

_start:
    ; 从内存加载值到寄存器
    mov eax, [first_num]    ; 将第一个数加载到EAX寄存器
    mov ebx, [second_num]   ; 将第二个数加载到EBX寄存器
    
    ; 使用寄存器执行加法运算
    add eax, ebx            ; EAX = EAX + EBX，计算两数之和
    
    ; 将结果保存回内存
    mov [total], eax        ; 将寄存器中的结果存储到total变量
    
    ; 退出程序
    mov eax, 1              ; 系统退出调用
    xor ebx, ebx            ; 设置退出码为0
    int 0x80                ; 调用内核