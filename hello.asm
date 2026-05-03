extern printf

section .data
    format db "Result: %d", 10, 0
section .text
    global main
main:
    sub rsp, 40
    mov eax, 10
    mov ebx, 20
    add eax, ebx
    lea rcx, [rel format]
    mov edx, eax
    call printf

    add rsp, 40
    mov eax, 0
    ret