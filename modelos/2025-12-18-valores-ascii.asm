; ============================================================
; MODELO 18/12/2025 (45%) - Valores ASCII de una cadena
; ------------------------------------------------------------
; Consigna:
;   Realizar programa assembler que permita ingresar una cadena
;   alfanumerica por pantalla. Al presionar Enter debera generar un
;   nuevo vector que contenga los valores ASCII de cada caracter
;   ingresado e imprimirlo por pantalla.
; 
; Casos de prueba:
;   Hola1 -> 72 111 108 97 49
;   AZaz09 -> 65 90 97 122 48 57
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
     
    cmp al, 0Dh ;toco enter? 
    je terminar ;si toco enter, dejo de leer
    
    mov [si], al ;no toco enter, guardo
    inc si
    inc bl ;cuento caracteres
    jmp leer ;sigo leyendo

terminar:
    cmp bl, 0
    je fin
    
    mov di, offset valores
    mov si, offset cadena
    
    mov ch, 0
    mov cl, bl 

copiar:    
    mov al, [si]
    mov [di], al
    inc si
    inc di 
    loop copiar
    
    mov si, offset valores
    mov ch, 0
    mov cl, bl
        
mostrar:
      
    mov ah, 0               
    mov al, [si] ;elemento actual               
    push cx      ;guardo el contador del ciclo grande
    
    mov di, 10   ;divisor en DI, no SI
    mov cx, 0    ;cuento los digitos de este numero
                    
dividir1:
    mov dx, 0                ; DX en 0 antes de cada div
    div di                   ; AX = AX / 10,  DX = resto (el digito)
    push dx                  ; guardo el digito
    inc cx
    cmp ax, 0
    jne dividir1             ; sigo hasta que el cociente sea 0
imprimir1:
    pop dx                   ; saco los digitos en orden inverso
    add dl, 30h              ; numero -> caracter
    mov ah, 2
    int 21h
    loop imprimir1 
    
    mov dl, ' '
    mov ah, 2
    int 21h
    
    pop cx ;recupero el contador del ciclo grande
    inc si ;avz
    loop mostrar
    

fin:             
    ret
    
msgPide db 0Dh, 0Ah, "Ingresar una cadena: $"
cadena db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
valores db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'$'