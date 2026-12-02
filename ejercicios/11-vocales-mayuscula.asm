; ============================================================
; EJERCICIO 11 - Vocales a MAYUSCULA
; ------------------------------------------------------------
; Consigna (Ejercicio 1, 45%):
;   Ingresar una cadena en minuscula por pantalla e ir
;   convirtiendo sus vocales a MAYUSCULA. La carga e impresion
;   del resultado se realizara al ingresar ENTER.
;
; Casos:
;   hola mundo -> hOlA mUndO
;   programa   -> prOgrAmA
;   xyz        -> xyz
; Estado: probado en emu8086
; Conceptos: minuscula -> mayuscula = restar 20h (32); cinco cmp
;            que van al mismo destino y un jmp que salta por
;            encima de la conversion; cerrar con '$' en Enter
; ============================================================
name "Vocales a mayuscula"
org 100h

    mov si, offset cadena    ; SI = proximo lugar libre

    mov dx, offset msgPide
    mov ah, 9
    int 21h

leer:
    mov ah, 1
    int 21h                  ; AL = tecla

    cmp al, 0Dh              ; Enter?
    je terminar
    cmp al, 'a'
    je esVocal
    cmp al, 'e'
    je esVocal
    cmp al, 'i'
    je esVocal
    cmp al, 'o'
    je esVocal
    cmp al, 'u'
    je esVocal

    jmp guardar              ; no es vocal: se guarda tal cual

esVocal:
    sub al, 20h              ; minuscula -> mayuscula

guardar:
    mov [si], al             ; guardo la letra (convertida o no)
    inc si
    jmp leer

terminar:
    mov dl, '$'
    mov [si], dl             ; cierro la cadena tras el ultimo caracter

    mov dx, offset msgRes
    mov ah, 9
    int 21h
    mov dx, offset cadena    ; imprimo el resultado
    mov ah, 9
    int 21h
    ret

msgPide db 0Dh,0Ah,"Ingresa un texto: $"
msgRes  db 0Dh,0Ah,"Resultado: $"
cadena  db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'$'
