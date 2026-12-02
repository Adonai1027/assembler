; ============================================================
; EJERCICIO 08 - Reverso de una cadena terminada en $
; ------------------------------------------------------------
; Consigna (Ejercicio 1, 45%):
;   Realice un programa en assembler para 8086 que permita
;   analizar una cadena de longitud n almacenada en un vector y
;   finalizada con $ y escriba el reverso en otro vector. Para
;   finalizar, imprima por pantalla la cadena resultante.
;
; Casos: HOLA$ -> ALOH   |   abc$ -> cba
; Estado: SIN CONFIRMAR en emu8086 (version corregida)
; Nota: aqui la cadena se ingresa por teclado hasta el '$'.
;   Otra lectura posible del enunciado: la cadena ya viene
;   precargada (cadena db "HOLA$") y el programa debe recorrerla
;   hasta el '$' para descubrir n.
; Conceptos: [si+bl] NO existe (solo registros de 16 bits en los
;            corchetes: BX/BP + SI/DI + desplazamiento); se lee
;            hacia atras con SI decreciente; '$' puesto justo
;            despues del ultimo caracter copiado
; ============================================================
name "Reverso"
org 100h

    mov si, offset cadena
    mov bx, 0                ; BX = contador (BH y BL en 0)

    mov dx, offset msgPide
    mov ah, 9
    int 21h

leer:
    mov ah, 1
    int 21h
    cmp al, '$'              ; ingreso el $?
    je terminar              ; si: dejo de leer
    mov [si], al             ; no: guardo
    inc si
    inc bl                   ; cuento caracteres
    jmp leer

terminar:
    cmp bx, 0                ; nada ingresado: nada que invertir
    je fin

    mov di, offset reverso   ; DI = destino (avanza)
    mov si, offset cadena
    add si, bx
    dec si                   ; SI = ultimo caracter (retrocede)
    mov cx, bx               ; CX = cantidad

copiar:
    mov al, [si]             ; leo desde el final
    mov [di], al             ; escribo desde el principio
    dec si
    inc di
    loop copiar

    mov dl, '$'
    mov [di], dl             ; cierro reverso justo despues del ultimo

    mov dx, offset msgRes
    mov ah, 9
    int 21h
    mov dx, offset reverso
    mov ah, 9
    int 21h

fin:
    ret

msgPide db 0Dh,0Ah,"Ingresar una cadena (termina con $): $"
msgRes  db 0Dh,0Ah,"Reverso: $"
cadena  db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
reverso db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'$'
