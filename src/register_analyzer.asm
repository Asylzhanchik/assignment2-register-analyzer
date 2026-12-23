default rel
global main

section .data
    value_a dq 100
    value_b dq 250
    value_c dq 500
    byte_data db 0x3A
    word_data dw 0x1234

    numbers dq 10, 20, 30, 40, 50

    bit_a db 0x3C
    bit_b db 0x0F

section .bss
    direct_result resq 1
    indirect_result resq 1
    indexed_result resq 1

    second_element resq 1
    third_element resq 1
    fifth_element resq 1

    and_result resb 1
    or_result resb 1
    xor_result resb 1
    not_result resb 1

section .text
main:
    mov rbp, rsp; for correct debugging
    push rbx

    ; Register assignment
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    ; RAX register relationship
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD

    ; RBX register relationship
    mov rbx, 0x123456789ABCDEF0
    mov bl, 0x55
    mov bx, 0x1122
    mov ebx, 0xAABBCCDD

    ; RCX register relationship
    mov rcx, 0x123456789ABCDEF0
    mov cl, 0x55
    mov cx, 0x1122
    mov ecx, 0xAABBCCDD

    ; RDX register relationship
    mov rdx, 0x123456789ABCDEF0
    mov dl, 0x55
    mov dx, 0x1122
    mov edx, 0xAABBCCDD

    ; Register and immediate addressing
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ; Direct memory addressing
    mov rax, [numbers]
    mov [direct_result], rax

    ; Register indirect addressing
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax

    ; Based-indexed addressing
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax

    ; Access the second element
    mov rax, [rbx + 8]
    mov [second_element], rax

    ; Access the third element
    mov rax, [rbx + rcx*8]
    mov [third_element], rax

    ; Access the fifth element
    mov rax, [rbx + rcx*8 + 16]
    mov [fifth_element], rax

    ; Zero flag
    mov rax, 25
    sub rax, 25

    ; Carry and sign flags
    mov ax, 3
    sub ax, 5

    ; Signed overflow
    mov al, 127
    add al, 1

    ; Bitwise AND
    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al

    ; Bitwise OR
    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al

    ; Bitwise XOR
    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al

    ; Bitwise NOT
    mov al, [bit_a]
    not al
    mov [not_result], al

    ; Restore RBX and exit
    pop rbx
    xor eax, eax
    ret
