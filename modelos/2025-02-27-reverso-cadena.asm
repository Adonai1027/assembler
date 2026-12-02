; ============================================================
; MODELO 27/02/2025 (45%) - Reverso de una cadena terminada en $
; ------------------------------------------------------------
; Consigna:
;   Realice un programa en assembler para 8086 que permita analizar una
;   cadena de longitud n almacenada en un vector y finalizada con $ y
;   escriba el reverso en otro vector. Para finalizar, imprima por
;   pantalla la cadena resultante.
; 
; Casos de prueba:
;   HOLA$ -> ALOH
;   abc$ -> cba
; ============================================================

org 100h
    
    mov si, offset cadena
    mov bx, 0  ; BX = contador de caracteres (BH y BL en 0) 
    
    mov dx, offset msgPide
    mov ah, 9
    int 21h

leer:      
    mov ah, 1
    int 21h
     
    cmp al, '$' ;ingreso el $? 
    je terminar ;si, dejo de leer
    
    mov [si], al ;no, guardo
    inc si
    inc bl ;cuento caracteres
    jmp leer ;sigo leyendo

terminar:
    cmp bx, 0                ; si no ingreso nada, no hay nada que invertir
    je fin

    mov di, offset reverso   ; DI = destino (avanza)
    mov si, offset cadena
    add si, bx
    dec si                   ; SI = ultimo caracter (retrocede)
    mov cx, bx               ; CX = cantidad de caracteres

copiar:
    mov al, [si]             ; leo desde el final
    mov [di], al             ; escribo desde el principio
    dec si                   ; retrocedo en cadena
    inc di                   ; avanzo en reverso
    loop copiar

    mov dl, '$'
    mov [di], dl             ; cierro "reverso" con $ justo despues del ultimo caracter
    ; mensaje
    mov dx, offset msgRes    
    mov ah, 9
    int 21h
    ; imprimo la cadena invertida
    mov dx, offset reverso   
    mov ah, 9
    int 21h

fin:
    ret

msgPide db 0Dh, 0Ah, "Ingresar una cadena (termina con signo peso): $"
msgRes  db 0Dh, 0Ah, "Reverso: $"
cadena  db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
reverso db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'$'