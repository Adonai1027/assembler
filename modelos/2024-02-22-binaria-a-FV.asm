; ============================================================
; MODELO 22/02/2024 (40%) - Cadena binaria -> vector de F y V
; ------------------------------------------------------------
; Consigna:
;   Realizar programa assembler que permita ingresar una cadena
;   binaria y almacenarla en memoria. Dicha cadena debera ser barrida
;   y generar un nuevo vector donde: si el caracter es 0 guarde una F
;   y si es 1 guarde una V. Al final del proceso imprimir en pantalla
;   el vector resultante.
;   (la foto del enunciado estaba cortada; se asume longitud fija de 8)
; 
; Casos de prueba:
;   10110011 -> VFVVFFVV
; ============================================================

org 100h

    mov si, offset cadena
    mov di, offset salida
    mov cx, 8
    
pedir:    
    mov dx, offset msgPedir
    mov ah, 9
    int 21h
    
    ;ingresar tecla
    mov ah, 1
    int 21h
    
    mov [si], al
    inc si
    
    loop pedir
    
    mov si, offset cadena
    mov cx, 8 
    
comparar:
    mov al, [si] ;me paro en la primer posicion
    cmp al, 30h   ;es cero?
    je esCero
    mov dl, 'V'  ;lo meto a una variable  
    
    jmp guardar
    
esCero:
    mov dl, 'F'  ;lo meto a una variable
    
guardar: 
    mov [di], dl ;guarda V o F segun corresponda
    inc si
    inc di
    loop comparar
        
    mov dx, offset salida
    mov ah, 9
    int 21h
    
    ret 
    
msgPedir db 0Dh, 0Ah, "Ingresar 1 o 0: $"    
cadena  db 0,0,0,0,0,0,0,0
salida  db 0,0,0,0,0,0,0,0,'$'