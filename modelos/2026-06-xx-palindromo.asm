; ============================================================
; MODELO xx/06/2026 (45%) - Palindromo
; ------------------------------------------------------------
; Consigna:
;   Realice un programa en assembler para 8086 que permita analizar
;   una cadena de texto (sin espacios) ingresada por teclado (de
;   longitud variable) e imprimir por pantalla si la misma es un
;   palindromo o no (se lee exactamente igual tanto de izquierda a
;   derecha como de derecha a izquierda).
; 
; Casos de prueba:
;   yohagoyogahoy -> Es palindromo
;   radar -> Es palindromo
;   hola -> No es palindromo
; ============================================================

org 100h
    
    mov si, offset cadena
    mov bl, 0 ;para contar caracteres 
    
    mov dx, offset msgPide
    mov ah, 9
    int 21h

leer:      
    mov ah, 1
    int 21h
     
    cmp al, 0Dh ; enter? (es CERO D, no la letra O)
    je terminar 
    
    cmp bl, 50
    je leer
            
    mov [si], al ; guardo
    inc si
    inc bl ;cuento caracteres
    jmp leer ;sigo leyendo

terminar:
    cmp bl, 0
    je fin
    
    mov si, offset cadena
    
    mov bh, 0
    mov di, si
    add di, bx
    dec di
    
comparar:
    cmp si, di
    jae esPalindromo
    mov al, [si]
    cmp al, [di]
    jne no
    inc si
    dec di
    jmp comparar
        
esPalindromo:
    mov dx, offset msgSi
    jmp mostrar 
    
no: 
    mov dx, offset msgNo
            
mostrar:
    mov ah, 9 
    int 21h

  
fin:             
    ret
    
msgPide db 0Dh, 0Ah, "Ingresar una palabra, pulsa enter para terminar: $"
msgSi db 0Dh, 0Ah, "Es palindromo$" 
msgNo db 0Dh, 0Ah, "No es palindromo$"
cadena db 50 dup(0)