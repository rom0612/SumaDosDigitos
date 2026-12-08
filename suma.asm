; Programa: Suma de dos dígitos decimales de rango (0-9)

section .data
    msg1    db "Ingresa el primer digito (0-9): "
    len1    equ $ - msg1

    msg2    db "Ingresa el segundo digito (0-9): "
    len2    equ $ - msg2

    msg_res db "El resultado de la suma es: "
    len_res equ $ - msg_res

    msg_err db "Error: Entrada invalida. Debe ser un digito entre 0 y 9.", 10
    len_err equ $ - msg_err

section .bss
    buf1      resb 2    ; Búfer para los dígitos ingresados (1 dígito + '\n')
    buf2      resb 2
    resultado resb 4    ; Búfer para almacenar el texto del resultado (2 dígitos + '\n' + '\0')

section .text
    global _start

_start:
    ; 1. Solicitar y leer el primer dígito
    mov eax, 4          ; Syscall sys_write
    mov ebx, 1
    mov ecx, msg1
    mov edx, len1
    int 0x80

    mov eax, 3          ; Syscall sys_read
    mov ebx, 0
    mov ecx, buf1
    mov edx, 2          ; Leer 2 bytes (dígito + '\n')
    int 0x80

    ; Validación del primer dígito ('0' <= buf1 <= '9')
    mov al, [buf1]
    cmp al, '0'
    jl error_entrada
    cmp al, '9'
    jg error_entrada

    ; 2. Solicitar y leer el segundo dígito
    mov eax, 4          ; Syscall sys_write
    mov ebx, 1
    mov ecx, msg2
    mov edx, len2
    int 0x80

    mov eax, 3          ; Syscall sys_read
    mov ebx, 0
    mov ecx, buf2
    mov edx, 2          ; Leer 2 bytes
    int 0x80

    ; Validación del segundo dígito ('0' <= buf2 <= '9')
    mov al, [buf2]
    cmp al, '0'
    jl error_entrada
    cmp al, '9'
    jg error_entrada

    ; 3. Conversión de ASCII a entero y Operación Aritmética
    mov al, [buf1]
    sub al, '0'         ; Convertir ASCII a valor numérico
    movzx eax, al

    mov bl, [buf2]
    sub bl, '0'
    movzx ebx, bl

    add eax, ebx        ; EAX = valor1 + valor2

    ; 4. Conversión del resultado numérico a cadena
    mov ecx, 10
    xor edx, edx
    div ecx             ; EAX = Cociente, EDX = Residuo

    cmp eax, 0
    je un_digito

    ; Si el resultado tiene dos dígitos:
    add al, '0'
    mov [resultado], al
    add dl, '0'
    mov [resultado + 1], dl
    mov byte [resultado + 2], 10
    mov edx, 3
    jmp mostrar_resultado

un_digito:
    ; Si el resultado tiene un solo dígito
    add dl, '0'
    mov [resultado], dl
    mov byte [resultado + 1], 10
    mov edx, 2

mostrar_resultado:
    ; 5. Mostrar el texto del resultado en pantalla
    push edx
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_res
    mov edx, len_res
    int 0x80
    pop edx

    mov eax, 4
    mov ebx, 1
    mov ecx, resultado
    int 0x80
    jmp salir

error_entrada:
    ; Manejo de error si la entrada está fuera del rango 0-9
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_err
    mov edx, len_err
    int 0x80

    mov eax, 1
    mov ebx, 1
    int 0x80

salir:
    ; Salida normal del programa
    mov eax, 1
    xor ebx, ebx
    int 0x80
