; ============================================================
; EJERCICIO 04 - 5 numeros de dos digitos + Numero Objetivo
; ------------------------------------------------------------
; Consigna (45%):
;   Utilizando interrupciones (sin libreria emu8086)
;   desarrollar un programa en assembler 8086 que permita al
;   usuario ingresar 5 numeros de dos digitos cada uno, mas un
;   sexto numero de dos digitos (el "Numero Objetivo").
;   Luego debera emitir por pantalla la suma de todos los
;   numeros de la serie que NO son iguales al objetivo.
;
; Casos (siempre dos teclas por numero):
;   12 34 12 50 07 y objetivo 12 -> 91
;   99 99 99 99 99 y objetivo 10 -> 495
;   20 20 20 20 20 y objetivo 20 -> 0
; Estado: probado en emu8086
; Conceptos: leer numero de 2 digitos (decenas*10 + unidades),
;            vector de 6 posiciones, [si+5], suma en 16 bits
;            (BX), imprimir hasta 3 digitos
; ============================================================
name "Numero objetivo"
org 100h

    mov si, offset numeros   ; SI al inicio (antes del ciclo)
    mov cx, 6                ; 5 de la serie + el objetivo

pedir:
    mov dx, offset msgPedir
    mov ah, 9
    int 21h

    mov ah, 1
    int 21h                  ; tecla de las decenas
    sub al, 30h
    mov bl, 10
    mul bl                   ; AL = decenas * 10
    mov bh, al               ; guardo las decenas en BH

    mov ah, 1
    int 21h                  ; tecla de las unidades
    sub al, 30h
    add al, bh               ; AL = numero completo

    mov [si], al             ; lo guardo en el vector
    inc si                   ; siguiente posicion
    loop pedir

    ; ---- comparar los 5 primeros contra el 6to (objetivo) ----
    mov si, offset numeros   ; SI vuelve al primero
    mov dl, [si+5]           ; DL = objetivo (6ta posicion)
    mov bx, 0                ; BX = suma (16 bits: puede pasar de 255)
    mov cx, 5

comparar:
    mov al, [si]             ; elemento actual
    cmp al, dl               ; igual al objetivo?
    je iguales               ; si: no lo sumo
    mov ah, 0                ; AX = AL
    add bx, ax               ; suma = suma + elemento
iguales:
    inc si
    loop comparar

    ; ---- imprimir la suma (hasta 3 digitos) ----
    mov dx, offset msgSuma
    mov ah, 9
    int 21h
    mov ax, bx               ; BX tiene la suma
    mov si, 10               ; divisor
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

msgPedir db 0Dh,0Ah,"Ingresar un numero de dos digitos: $"
msgSuma  db 0Dh,0Ah,"Suma de los que no son iguales al objetivo: $"
numeros  db 0,0,0,0,0,0
