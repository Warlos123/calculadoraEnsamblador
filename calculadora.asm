extern _leerNumero
extern _pedirNumeros
extern _calcularSuma
extern _calcularResta
extern _calcularMultiplicacion
extern _calcularCociente
extern _calcularResiduo
extern _imprimirResultado
extern num1
extern num2

section .data
text_menu db "== MENU ==", 10, 
        db "1. Sumar", 10, 
        db   "2. Restar", 10, 
        db   "3. Multiplicar", 10, 
        db   "4. Cociente", 10, 
        db   "5. Residuo", 10, 
        db  "6. Salir", 10, 
        db    "Seleccione una opcion: ", 0

text_menu_length equ $ - text_menu

text_invalido db "OPCION INVALIDA: Ingrese un numero entre 1-6...", 10

text_invalido_length equ $ - text_invalido

resultado dq 0
NEXT_LINE db 10 

section .bss
    opcion resb 2


section .text
global _start
_start: 

loop_menu:
    mov rax, 1
    mov rdi, 1
    mov rsi, text_menu
    mov rdx, text_menu_length
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, opcion
    mov rdx, 2
    syscall

    mov al, [opcion + 1]
    cmp al, 10 
    jne limpiar_buffer

    mov al, [opcion]

    cmp al, '1'
    je caso_1

    cmp al, '2'
    je caso_2

    cmp al, '3'
    je caso_3

    cmp al, '4'
    je caso_4

    cmp al, '5'
    je caso_5

    cmp al, '6'
    je caso_6

caso_invalido:
    mov rax, 1
    mov rdi, 1
    mov rsi, text_invalido
    mov rdx, text_invalido_length
    syscall 
    jmp loop_menu

limpiar_buffer: 
    mov rax, 0 
    mov rdi, 0
    mov rsi, opcion
    mov rdx, 256
    syscall
    jmp caso_invalido

;SUMA
caso_1:
    call _pedirNumeros
    mov rdi, [num1]
    mov rsi, [num2]
    call _calcularSuma
    mov rdi, rax
    call _imprimirResultado
    jmp loop_menu

;RESTA
caso_2:
    call _pedirNumeros
    mov rdi, [num1]
    mov rsi, [num2]
    call _calcularResta
    mov rdi, rax
    call _imprimirResultado
    jmp loop_menu

;MULTIPLICACION
caso_3:
    call _pedirNumeros
    mov rdi, [num1]
    mov rsi, [num2]
    call _calcularMultiplicacion
    mov rdi, rax
    call _imprimirResultado
    jmp loop_menu

;COCIENTE
caso_4:
    call _pedirNumeros
    mov rdi, [num1]
    mov rsi, [num2]
    call _calcularCociente
    mov rdi, rax 
    call _imprimirResultado
    jmp loop_menu

;RESIDUO
caso_5:
    call _pedirNumeros
    mov rdi, [num1]
    mov rsi, [num2]
    call _calcularResiduo
    mov rdi, rax 
    call _imprimirResultado
    jmp loop_menu

caso_6:
    jmp finalizar



finalizar:
    mov rax, 60
    mov rdi, 0 
    syscall



    






