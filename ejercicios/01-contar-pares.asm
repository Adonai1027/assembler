; ============================================================
; EJERCICIO 01 - Contar pares en un vector
; ------------------------------------------------------------
; Consigna (practica propia, calentamiento):
;   Dado el vector  vec db 10,21,2,200,35,44,21,9,11,22
;   contar cuantos elementos son PARES y mostrar el resultado
;   con el mensaje "Cantidad de pares: ". Sin librerias.
;
; Salida esperada: Cantidad de pares: 5
; Estado: SIN PROBAR en emu8086 (solucion de referencia)
; Conceptos: vector con SI, loop con CX, test, imprimir
;            numero de varios digitos (push/pop)
; ============================================================
name "Contar pares"
org 100h

    mov si, offset vec       ; SI apunta al primer elemento
    mov cx, 10               ; 10 elementos
    mov bl, 0                ; BL = contador de pares

recorrer:
    mov al, [si]             ; AL = elemento actual
    test al, 1               ; mira el bit 0 (0 si es par)
    jnz siguiente            ; no dio 0: es impar, no cuento
    inc bl                   ; es par: contador + 1
siguiente:
    inc si                   ; paso al proximo elemento
    loop recorrer

    mov dx, offset msg       ; imprimo el mensaje
    mov ah, 9
    int 21h

    ; ---- imprimir BL (puede tener varios digitos) ----
    mov bh, 0
    mov ax, bx               ; AX = contador
    mov si, 10               ; divisor
    mov cx, 0                ; cuenta los digitos
dividir:
    mov dx, 0
    div si                   ; AX = AX / 10, DX = resto
    push dx                  ; guardo el digito
    inc cx
    cmp ax, 0
    jne dividir
imprimir:
    pop dx                   ; saco los digitos al reves
    add dl, 30h              ; numero -> caracter
    mov ah, 2
    int 21h
    loop imprimir
    ret

vec db 10,21,2,200,35,44,21,9,11,22
msg db "Cantidad de pares: $"
