; ============================================================
; MODELO 20/02/2025 (45%) - Separar digitos y otros caracteres (10 teclas)
; ------------------------------------------------------------
; Consigna:
;   Realizar un programa Assembler 8086 que permita ingresar por teclado
;   10 caracteres y separe en dos vectores. Colocar en un vector los
;   digitos y en otro vector, el resto de los caracteres. Al finalizar
;   debera imprimir el vector de numeros.
;   Se solicita: codificar el programa en lenguaje Assembler para el 8086.
; 
; Casos de prueba:
;   a1b2c3d4e5 -> digitos 12345 | caracteres abcde
;   1234567890 -> digitos 1234567890 | caracteres (vacio)
; ============================================================

org 100h
    
    mov si, offset digito
    mov di, offset caracter
    
    mov cx, 10 
    
    mov dx, offset msgPide
    mov ah, 9
    int 21h

leer:      
    mov ah, 1
    int 21h
     
    cmp al, '0'  
    jb esCaracter 
    cmp al, '9'
    ja esCaracter
    
    mov [si], al ;es digito
    inc si
    
    jmp siguiente ;sigo leyendo

esCaracter:
    mov [di], al
    inc di

siguiente:
    loop leer
    
    mov dl, '$'
    mov [si], dl
    mov [di], dl
    
    ;muestro el msj
    mov dx, offset msgDig
    mov ah, 9
    int 21h
    ;muestro el digito
    mov dx, offset digito
    mov ah, 9 
    int 21h
    
    ;muestro el msj
    mov dx, offset msgCar
    mov ah, 9
    int 21h
    ;muestro el caracter
    mov dx, offset caracter
    mov ah, 9 
    int 21h   
             
    ret
    
msgPide db 0Dh, 0Ah, "Ingresar una cadena: $"

msgDig db 0Dh, 0Ah, "Digito: $"
msgCar db 0Dh, 0Ah, "Caracter: $"

digito db 0,0,0,0,0,0,0,0,0,0,'$'   
caracter db 0,0,0,0,0,0,0,0,0,0,'$'