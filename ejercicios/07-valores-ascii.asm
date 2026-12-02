; ============================================================
; EJERCICIO 07 - Valores ASCII de una cadena
; ------------------------------------------------------------
; Consigna (Ejercicio 3, 45%):
;   Realizar programa assembler que permita ingresar una cadena
;   alfanumerica por pantalla. Al presionar Enter debera generar
;   un nuevo vector que contenga los valores ASCII de cada
;   caracter ingresado e imprimirlo por pantalla.
;
; Casos:
;   Hola1  -> 72 111 108 97 49
;   AZaz09 -> 65 90 97 122 48 57
; Estado: probado en emu8086
; Conceptos: leer hasta Enter (0Dh) con jmp (no con loop),
;            un caracter YA ES su codigo ASCII (se copia igual
;            y cambia como se imprime: como numero), ciclo grande
;            + algoritmo de dividir por 10 con push cx / pop cx
;            y divisor en DI
; ============================================================
name "Valores ASCII"
org 100h

    mov si, offset cadena
    mov bl, 0                ; cuenta los caracteres

    mov dx, offset msgPide
    mov ah, 9
    int 21h

leer:
    mov ah, 1
    int 21h                  ; AL = tecla

    cmp al, 0Dh              ; Enter?
    je terminar              ; si: dejo de leer (no se guarda)

    mov [si], al             ; no: lo guardo
    inc si
    inc bl                   ; cuento
    jmp leer                 ; sigo leyendo

terminar:
    cmp bl, 0                ; si solo apreto Enter, no hay nada
    je fin

    ; ---- copiar cadena -> valores ----
    mov di, offset valores
    mov si, offset cadena
    mov ch, 0
    mov cl, bl               ; CX = cantidad
copiar:
    mov al, [si]
    mov [di], al
    inc si
    inc di
    loop copiar

    ; ---- imprimir cada valor como numero ----
    mov si, offset valores
    mov ch, 0
    mov cl, bl               ; CX = cantidad otra vez

mostrar:
    mov ah, 0
    mov al, [si]             ; AX = elemento actual
    push cx                  ; guardo el contador del ciclo grande

    mov di, 10               ; divisor en DI, no en SI
    mov cx, 0                ; cuenta los digitos de este numero
dividir1:
    mov dx, 0
    div di                   ; AX = AX / 10, DX = resto
    push dx                  ; guardo el digito
    inc cx
    cmp ax, 0
    jne dividir1
imprimir1:
    pop dx                   ; saco el digito
    add dl, 30h
    mov ah, 2
    int 21h
    loop imprimir1

    mov dl, ' '              ; espacio entre numeros
    mov ah, 2
    int 21h

    pop cx                   ; recupero el contador del ciclo grande
    inc si
    loop mostrar

fin:
    ret

msgPide db 0Dh,0Ah,"Ingresar una cadena: $"
cadena  db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
valores db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
