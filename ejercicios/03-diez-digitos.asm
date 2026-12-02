; ============================================================
; EJERCICIO 03 - 10 digitos: maximo, cantidad de pares y suma
; ------------------------------------------------------------
; Consigna (45%):
;   Utilizando interrupciones (sin libreria emu8086)
;   desarrollar un programa en assembler 8086 que permita al
;   usuario ingresar por teclado 10 digitos y luego imprima
;   por pantalla: el valor maximo, la cantidad de numeros
;   pares de la serie y la suma de todos los digitos
;   ingresados.
;
; Casos:
;   1 2 3 4 5 6 7 8 9 0 -> maximo 9, pares 5,  suma 45
;   diez 9              -> maximo 9, pares 0,  suma 90
;   diez 8              -> maximo 8, pares 10, suma 80
; Estado: probado en emu8086
; Conceptos: test (no and), BX con dos contadores (BH y BL),
;            imprimir numeros de 2 digitos (divisor en SI)
; ============================================================
name "10 digitos"
org 100h

    mov bx, 0              ; BL = suma | BH = cantidad de pares
    mov cx, 10             ; 10 digitos

pedir:
    mov dx, offset msgPide
    mov ah, 9
    int 21h

    mov ah, 1
    int 21h
    sub al, 30h            ; AL = digito

    add bl, al             ; suma

    test al, 1             ; bit 0 del digito (0 = par)
    jnz sigue
    inc bh                 ; par: cuento
sigue:

    cmp al, maximo         ; maximo
    jbe finMax
    mov maximo, al
finMax:
    loop pedir

    ; ---- maximo (un solo digito) ----
    mov dx, offset msgMax
    mov ah, 9
    int 21h
    mov dl, maximo
    add dl, 30h
    mov ah, 2
    int 21h

    ; ---- cantidad de pares (puede ser 10) ----
    mov dx, offset msgPares
    mov ah, 9
    int 21h
    mov ah, 0
    mov al, bh             ; AX = pares
    mov si, 10             ; divisor (SI, asi no se pisa BX)
    mov cx, 0
dividir1:
    mov dx, 0
    div si
    push dx
    inc cx
    cmp ax, 0
    jne dividir1
imprimir1:
    pop dx
    add dl, 30h
    mov ah, 2
    int 21h
    loop imprimir1

    ; ---- suma (puede llegar a 90) ----
    mov dx, offset msgSuma
    mov ah, 9
    int 21h
    mov ah, 0
    mov al, bl             ; AX = suma
    mov si, 10
    mov cx, 0
dividir2:
    mov dx, 0
    div si
    push dx
    inc cx
    cmp ax, 0
    jne dividir2
imprimir2:
    pop dx
    add dl, 30h
    mov ah, 2
    int 21h
    loop imprimir2

    ret

msgPide  db 0Dh,0Ah,"Ingrese un digito: $"
msgMax   db 0Dh,0Ah,"El maximo es: $"
msgPares db 0Dh,0Ah,"Cantidad de numeros pares: $"
msgSuma  db 0Dh,0Ah,"Suma de todos los digitos: $"
maximo   db 0
