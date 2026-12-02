; ============================================================
; EJERCICIO 10 - Copiar los elementos distintos a uno ingresado
; ------------------------------------------------------------
; Consigna (Ejercicio 1, 45%):
;   Realizar un programa Assembler 8086 que permita recorrer un
;   vector precargado de 10 elementos y copiar a un segundo
;   vector, los contenidos diferentes a uno ingresado por
;   teclado. Se solicita: realizar el Diagrama de Flujo y
;   codificar el programa en lenguaje Assembler para el 8086.
;
; Vector: 1,22,33,4,1,4,34,24,17,1
; Casos (siempre dos teclas):
;   22 -> 1 33 4 1 4 34 24 17 1
;   04 -> 1 22 33 1 34 24 17 1
;   99 -> 1 22 33 4 1 4 34 24 17 1 (todos)
; Estado: SIN CONFIRMAR en emu8086 (version corregida)
; Conceptos: copiar el ELEMENTO ([si]) y no la tecla; convertir
;            la tecla a numero (sub 30h) para comparar; BL se usa
;            primero de multiplicador y recien despues se
;            inicializa como contador (conflicto de registros)
; ============================================================
name "Copiar diferentes"
org 100h

    mov si, offset precargado
    mov di, offset segundo
    mov cx, 10

    mov dx, offset msgPide
    mov ah, 9
    int 21h

    ; ---- leer el valor de dos digitos ----
    mov ah, 1
    int 21h                  ; decenas
    sub al, 30h
    mov bl, 10               ; BL de multiplicador...
    mul bl
    mov bh, al
    mov ah, 1
    int 21h                  ; unidades
    sub al, 30h
    add al, bh               ; AL = valor ingresado

    mov bl, 0                ; ...y recien ahora BL es el contador

preguntar:
    mov dl, [si]             ; DL = elemento actual
    cmp dl, al               ; es igual al ingresado?
    je siguiente             ; si: no lo copio
    mov [di], dl             ; no: copio el ELEMENTO
    inc di
    inc bl                   ; copiados + 1
siguiente:
    inc si
    loop preguntar

    cmp bl, 0                ; si no se copio nada, no hay que mostrar
    je fin

    mov dx, offset msgDistinto
    mov ah, 9
    int 21h

    mov si, offset segundo
    mov ch, 0
    mov cl, bl               ; CX = cantidad de copiados

mostrar:
    mov ah, 0
    mov al, [si]             ; AX = elemento actual
    push cx                  ; guardo el contador del ciclo grande

    mov di, 10               ; divisor
    mov cx, 0                ; digitos de este numero
dividir1:
    mov dx, 0
    div di
    push dx                  ; guardo el DIGITO
    inc cx
    cmp ax, 0
    jne dividir1
imprimir1:
    pop dx                   ; saco el DIGITO
    add dl, 30h
    mov ah, 2
    int 21h
    loop imprimir1

    mov dl, ' '
    mov ah, 2
    int 21h

    pop cx                   ; recupero el contador del ciclo grande
    inc si
    loop mostrar

fin:
    ret

msgPide     db 0Dh,0Ah,"Ingresar un valor (2 digitos): $"
msgDistinto db 0Dh,0Ah,"Diferentes: $"
precargado  db 1,22,33,4,1,4,34,24,17,1
segundo     db 0,0,0,0,0,0,0,0,0,0
