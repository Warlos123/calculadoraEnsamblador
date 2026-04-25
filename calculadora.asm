section .data

resultado dq 0

section .text
global _start
_start: 

mov rdi, 4 
mov rsi, 2 

call calcular_suma      ; ejemplo de como usar las funciones
add rax, '0'    ;hacer la respuesta texto
mov [resultado], rax
jmp mostrarTexto






mostrarTexto: 
    mov rax, 1
    mov rdi, 1
    mov rsi, resultado 
    mov rdx, 8
    syscall 

finalizar: 
    mov rax, 60
    mov rdi, 0 
    syscall



    
calcular_suma: 
    mov r8, rdi
    mov r9, rsi 

    mov rax, 0 ; = mov rax, 0 

    add rax, r8 
    add rax, r9

ret

calcular_resta: 
    mov r8, rdi 
    mov r9, rsi 

    mov rax, 0 

    sub r8, r9
    mov rax, r8

    pop r8
    pop r9
    pop rax

ret 

calcular_multiplicacion: 
    mov rax, rdi ; rax para la operacion mul 
    mov r9, rsi 

    mul r9 

ret 

calcuilar_cociente: 
    mov rax, rdi    ; dividendo 
    mov rdx, 0
    mov r9, rsi    ; divisor

    div r9 


ret 

calcuilar_residuo: 
    mov rax , rdi    ; dividendo 
    mov rdx, 0
    mov r9, rsi    ; divisor

    div r9 

    mov rax, rdx ;mover residuo a retorno

ret 



