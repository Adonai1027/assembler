; ============================================================
; EJERCICIO 05 - Cadena binaria -> vector de F y V
; ------------------------------------------------------------
; Consigna (40%):
;   Realizar programa assembler que permita ingresar una cadena
;   binaria y almacenarla en memoria. Dicha cadena debera ser
;   barrida y generar un nuevo vector donde: si el caracter es
;   0 guarde una F y si es 1 guarde una V. Al final del proceso
;   imprimir en pantalla el vector resultante.
;   (el enunciado de la foto estaba cortado; se asume una cadena
;   de longitud fija, aqui 8 caracteres)
;
; Caso: 10110011 -> VFVVFFVV
; Estado: SIN CONFIRMAR en emu8086 (version corregida)
; Conceptos: if/else con jmp (dos caminos que se juntan),
;            trabajar con caracteres (sin restar 30h), cerrar un
;            vector con '$' para imprimirlo con el servicio 9
; ============================================================
name "Binaria a F y V"
org 100h

    mov si, offset cadena
    mov di, offset salida
    mov cx, 8

pedir:
    mov dx, offset msgPedir
    mov ah, 9
    int 21h

    mov ah, 1
    int 21h                  ; AL = '0' o '1'
    mov [si], al
    inc si
    loop pedir

    mov si, offset cadena    ; vuelvo al inicio
    mov cx, 8

comparar:
    mov al, [si]
    cmp al, 30h              ; es '0'?
    je esCero
    mov dl, 'V'              ; es '1'
    jmp guardar              ; salto por encima del caso del cero
esCero:
    mov dl, 'F'
guardar:
    mov [di], dl             ; guardo V o F
    inc si
    inc di
    loop comparar

    mov dx, offset msgRes
    mov ah, 9
    int 21h
    mov dx, offset salida    ; salida termina en '$'
    mov ah, 9
    int 21h
    ret

msgPedir db 0Dh,0Ah,"Ingresar 1 o 0: $"
msgRes   db 0Dh,0Ah,"Resultado: $"
cadena   db 0,0,0,0,0,0,0,0
salida   db 0,0,0,0,0,0,0,0,'$'
