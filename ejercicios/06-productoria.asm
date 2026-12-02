; ============================================================
; EJERCICIO 06 - Productoria de los mayores a 5
; ------------------------------------------------------------
; Consigna (Pregunta 3, 4,00 puntos):
;   Realizar un programa assembler para arquitectura 8086 que,
;   dado un vector con 14 elementos fijos precargados, almacene
;   en la variable Producto la productoria de los numeros
;   mayores a 5 visualizando los resultados parciales en
;   pantalla.
;
; Vector de prueba: 3,7,2,6,1,8,9,4,2,5,6,1,3,2
;   parciales esperados: 7, 42, 336, 3024, 18144
;   (el 5 no cuenta: no es mayor que 5)
; Estado: SIN PROBAR en emu8086 (solucion de referencia)
; Conceptos: Producto arranca en 1 (no en 0), mul de 16 bits
;            (DX:AX = AX * operando), el producto vive en una
;            variable porque los registros se pisan, push cx /
;            pop cx para proteger el contador, divisor en DI
;            porque SI es el puntero al vector
; Ojo: en 16 bits entran hasta 65535; el vector de prueba
;      no se pasa.
; ============================================================
name "Productoria"
org 100h

    mov si, offset vec       ; SI = puntero al vector
    mov cx, 14               ; 14 elementos

recorrer:
    mov al, [si]             ; elemento actual
    cmp al, 5
    jbe siguiente            ; si es <= 5, no se multiplica

    mov ah, 0                ; AX = elemento
    mov bx, ax               ; BX = elemento (16 bits)
    mov ax, Producto
    mul bx                   ; DX:AX = AX * BX (DX queda en 0)
    mov Producto, ax         ; guardo el producto en la variable

    push cx                  ; protejo el contador del ciclo grande
    mov dx, offset msgParcial
    mov ah, 9
    int 21h
    mov ax, Producto         ; cargo despues del mensaje (AH=9 pisa AX)
    mov di, 10               ; divisor en DI (SI es el puntero)
    mov cx, 0
dividir1:
    mov dx, 0
    div di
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
    pop cx                   ; recupero el contador

siguiente:
    inc si
    loop recorrer
    ret

vec        db 3,7,2,6,1,8,9,4,2,5,6,1,3,2
Producto   dw 1
msgParcial db 0Dh,0Ah,"Producto parcial: $"
