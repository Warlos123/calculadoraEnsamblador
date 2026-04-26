section .data
    text_error db "ERROR: Divion por cero! Vuelva a intentarlo...", 10
    text_error_length equ $ - text_error

    text_input1 db "Ingrese el primer num:", 10
    text_input1_length equ $ - text_input1

    text_input2 db "Ingrese el segundo num:", 10
    text_input2_length equ $ - text_input2

    text_resultado db "Resultado: ", 10
    new_line db 10

section .bss   
    char_leer resb 1
    num1 resq 1
    num2 resq 1

section .text
global _leerNumero
_leerNumero:
    push rsi
    mov r15, rsi
    mov qword [r15], 0 

.loop_leer:
    mov rax, 0
    mov rdi, 0
    mov rsi, char_leer
    mov rdx, 1
    syscall

    mov rbx, 0 
    mov bl, byte [char_leer]
    cmp bl, 10
    je .fin_leer

    sub bl, '0'
    mov rax, [r15]
    mov rcx, 10
    mul rcx

    add rax, rbx
    mov [r15], rax

    jmp .loop_leer

.fin_leer:
    pop rsi
    ret




global _pedirNumeros
_pedirNumeros:
    ;PRINT
    mov rax, 1 
    mov rdi, 1 
    mov rsi, text_input1
    mov rdx, text_input1_length
    syscall

    mov rsi, num1
    call _leerNumero

    ;PRINT
    mov rax, 1 
    mov rdi, 1 
    mov rsi, text_input2
    mov rdx, text_input2_length
    syscall

    mov rsi, num2
    call _leerNumero

    ret


;Definir como variables globales para poder usarlas en calculadora.asm
global num1 
global num2

global _calcularSuma
_calcularSuma:
    ;rdi = num1, rsi = num2
    mov rax, rdi
    add rax, rsi

    ret ;resultado en rax



global _calcularResta
_calcularResta:
    ;rdi = num1, rsi = num2
    mov rax, rdi
    sub rax, rsi
    
    ret ;resultado en rax


global _calcularMultiplicacion
_calcularMultiplicacion:
    ;rdi = num1, rsi = num2
    mov rax, rdi
    mov rdx, 0 ;limpiamos rdx
    mul rsi ;num1 x num2
    ret ;resultado en rax



global _calcularCociente
_calcularCociente:
    ;rdi = num1, rsi = num2
    cmp rsi, 0
    je .invalido ;verifica que no sea division por 0

    mov rax, rdi    ; dividendo 
    mov rdx, 0
    mov r9, rsi    ; divisor
    
    div r9 
    
    ret 

.invalido:
    mov rax, 1 
    mov rdi, 1 
    mov rsi, text_error
    mov rdx, text_error_length
    syscall

    mov rax, 0 ;0 como resultado
    ret


global _calcularResiduo
_calcularResiduo:
    ;rdi = num1, rsi = num2
    cmp rsi, 0
    je .invalido ;verifica que no sea division por 0

    mov rax , rdi    ; dividendo 
    mov rdx, 0
    mov r9, rsi    ; divisor

    div r9 

    mov rax, rdx ;mover residuo a retorno

    ret 


.invalido:
    mov rax, 1 
    mov rdi, 1 
    mov rsi, text_error
    mov rdx, text_error_length
    syscall

    mov rax, 0 ;0 como resultado
    ret


global _imprimirResultado
_imprimirResultado:
    
    mov rax, rdi 
    mov r8, 0 


.loop_convertir: 

    xor rdx, rdx 
    mov rcx, 10
    div rcx 
    add dl, '0'
    push rdx 
    inc r8
    
    cmp rax, 0
    jne .loop_convertir

    mov rax, 1 
    mov rdi, 1 
    mov rsi, text_resultado
    mov rdx, 11
    syscall

.loop_imprimir: 
    cmp r8, 0 
    je .fin  

    mov rsi, rsp 
    mov rax, 1
    mov rdi, 1 
    mov rdx, 1 
    syscall


    pop rcx
    dec r8
    jmp .loop_imprimir

.fin: 
    mov rax, 1 
    mov rdi, 1 
    mov rsi, new_line
    mov rdx, 1 
    syscall
ret 

