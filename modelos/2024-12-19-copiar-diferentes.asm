; ============================================================
; MODELO 19/12/2024 (45%) - Copiar los elementos distintos a uno ingresado
; ------------------------------------------------------------
; Consigna:
;   Realizar un programa Assembler 8086 que permita recorrer un vector
;   precargado de 10 elementos y copiar a un segundo vector, los
;   contenidos diferentes a uno ingresado por teclado.
;   Se solicita: realizar el Diagrama de Flujo y codificar el programa
;   en lenguaje Assembler para el 8086.
; 
; Casos de prueba:
;   Vector 1,22,33,4,1,4,34,24,17,1 (se ingresan siempre dos teclas)
;   22 -> 1 33 4 1 4 34 24 17 1
;   04 -> 1 22 33 1 34 24 17 1
;   99 -> todos
; ============================================================

org 100h
    mov si, offset precargado
    mov di, offset segundo
    mov cx, 10

    mov dx, offset msgPide
    mov ah, 9
    int 21h
    
    ;ingresa usu
    ; tecla de las decenas
    mov ah, 1
    int 21h                  
    sub al, 30h              ; AL = 4
    mov bl, 10
    mul bl                   ; AX = AL * BL = 40 (queda en AL)
    mov bh, al               ; guardo las decenas en BH
    ; tecla de las unidades
    mov ah, 1
    int 21h                  
    sub al, 30h              ; AL = 7
    add al, bh               ; AL = 7 + 40 = 47
    
    mov bl, 0 ;cuento cuantos elementos se copian, pongo aca para que no se pise
preguntar:
    mov dl, [si] ;dl es el elemento actual del vector, un aux   
    cmp dl, al ; es igual al que ingreso?
    je siguiente ;si, no lo copio
    mov [di], dl ;no, lo copio
    inc di
    inc bl ;copie +1 elemento  

siguiente:
    inc si
    loop preguntar
    
    cmp bl, 0
    je fin
    
    ;titulo
    mov dx, offset msgDistinto   
    mov ah, 9
    int 21h

    mov si, offset segundo       ; recorro el vector de copiados
    mov ch, 0
    mov cl, bl                   ; CX = cantidad de copiados

mostrar:
    mov ah, 0
    mov al, [si]                 ; AX = elemento actual
    push cx                      ; guardo el contador del ciclo grande

    mov di, 10                   ; divisor
    mov cx, 0                    ; cuenta los digitos de este número
dividir1:
    mov dx, 0
    div di                       ; AX = AX / 10, DX = resto
    push dx                      ; guardo el DiGITO
    inc cx
    cmp ax, 0
    jne dividir1
imprimir1:
    pop dx                       ; saco el DiGITO
    add dl, 30h
    mov ah, 2
    int 21h
    loop imprimir1

    mov dl, ' '                  ; espacio entre numeros
    mov ah, 2
    int 21h

    pop cx                       ; recupero el contador del ciclo grande
    inc si
    loop mostrar

fin:
    ret 

msgPide db 0Dh, 0Ah, "Ingresar un valor: $"
msgDistinto db 0Dh, 0Ah, "Diferentes: $"

precargado db 1,22,33,4,1,4,34,24,17,1
segundo db 0,0,0,0,0,0,0,0,0,0,'$'