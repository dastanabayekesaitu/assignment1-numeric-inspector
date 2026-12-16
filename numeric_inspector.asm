; Assignment 1: - Numeric Inspector
; Student : Dastan Bayekes
; Group: IT - 2604

section .data
    byte_value      db 0x2A
    word_value      dw 0x1234
    dword_value     dd 0x12345678
    qword_value     dq 0x1122334455667788
    first_number    dq 125
    second_number   dq 8
    signed_number   dq -37

    MULTIPLIER      equ 3

section .bss
    byte_copy       resq 1
    word_copy       resq 1
    dword_copy      resq 1
    qword_copy      resq 1
    first_copy      resq 1
    second_copy     resq 1

    addition_result     resq 1
    subtraction_result  resq 1
    multiplication_result resq 1
    division_quotient   resq 1
    division_remainder  resq 1
    signed_result       resq 1

section .text
    global main

main:
    movzx rax, byte [byte_value]
    mov     [byte_copy], rax

    movzx rax, word [word_value]
    mov     [word_copy], rax

    mov     eax, dword [dword_value]
    mov     [dword_copy], rax

    mov     rax, qword [qword_value]
    mov     [qword_copy], rax

    mov     rax, qword [first_number]
    mov     [first_copy], rax

    mov     rbx, qword [second_number]
    mov     [second_copy], rbx

    mov     rax, [first_number]
    add     rax, [second_number]
    mov     [addition_result], rax

    mov     rax, [first_number]
    sub     rax, [second_number]
    mov     [subtraction_result], rax

    mov     rax, [first_number]
    imul    rax, qword [second_number]
    mov     [multiplication_result], rax

    mov     rax, [first_number]
    xor     rdx, rdx
    div     qword [second_number]
    mov     [division_quotient], rax
    mov     [division_remainder], rdx

    mov     rax, [signed_number]
    add     rax, [second_number]
    mov     [signed_result], rax

    xor     eax, eax
    ret
