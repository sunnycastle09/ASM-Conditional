extern printf
extern scanf

section .data  
    enter_num db "Enter Number: ", 0
    num db "%d", 0  
    high db "Greater than 10", 0
    low db "It's 10 or Lower than 10", 0
section .bss
    r_num resd 1
section .text
    global main
main:
    sub rsp, 40
    lea rcx, [rel enter_num]
    call printf
    lea rcx, [rel num]
    lea rdx, [rel r_num]
    call scanf

    mov eax, [rel r_num]
    cmp eax, 10
    jg .Greater
    lea rcx, [rel low]
    call printf
    jmp .exit
.Greater:
    lea rcx, [rel high]
    call printf
.exit:
    xor eax, eax
    add rsp, 40
    ret