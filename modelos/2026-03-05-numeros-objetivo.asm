; ============================================================
; MODELO 05/03/2026 (45%) - 5 numeros de dos digitos + Numero Objetivo
; ------------------------------------------------------------
; Consigna:
;   Utilizando interrupciones (sin libreria emu8086) desarrollar un
;   programa en assembler 8086 que permita al usuario ingresar 5 numeros
;   de dos digitos cada uno, mas un sexto numero de dos digitos (el
;   "Numero Objetivo"). Luego debera emitir por pantalla la suma de
;   todos los numeros de la serie que NO son iguales al objetivo.
; 
; Casos de prueba:
;   12 34 12 50 07 y objetivo 12 -> 91
;   99 99 99 99 99 y objetivo 10 -> 495
;   20 20 20 20 20 y objetivo 20 -> 0
; ============================================================

org 100h
    ;hago que el puntero SI apunte al vector
    mov si, offset numeros
    mov cx, 6 ;loop
pedir:                               
    ;msj por pantalla
    mov dx, offset msgPedir
    mov ah, 9
    int 21h
                                   
    ;ingresar numero de dos digitos
    mov ah, 1
    int 21h              ; lee la tecla '4' -> AL = 34h
    sub al, 30h          ; AL = 4
    
    mov bl, 10
    mul bl               ; AX = AL * BL = 4 * 10 = 40  (queda en AL)
    mov bh, al           ; guardo las decenas (40) en BH

    mov ah, 1
    int 21h              ; lee la tecla '7' -> AL = 37h
    sub al, 30h          ; AL = 7
    add al, bh           ; AL = 7 + 40 = 47
 
    ;guardo AL que tiene el numero completo en la primer posicion del vector
    mov [si], al
    
    ;avz
    inc si   
    
    loop pedir
    
;comparo las posicion contra la ultima
    ;lo veo como un Ambiente esto
    mov si, offset numeros ;nuevamente al inicio
    mov dl, [si+5] ;modo de dir indexado, guardo en DL el objetivo
    mov bx, 0 ;suma, uso BX porque sumando hasta 99 supera el BL
    mov cx, 5 ;loopeo hasta 5
    
comparar:
    mov al, [si] ;me paro en el elemento actual 
    cmp al, dl ;comparo el elem actual contra el objetivo
    je iguales ;jump equal
    mov ah, 0
    add bx, ax ;suma=suma+elem actual (entre aca porque no son iguales) 

     
iguales:
    inc si ;avz
    loop comparar 

    ;mensaje: suma + numero 
    mov dx, offset msgSuma
    mov ah, 9
    int 21h
    ;algoritmo para dividir por 10 (tiene tres digitos)
    mov ax, bx ;BX tiene la suma
    mov si, 10
    mov cx, 0
    
    dividir2:
    
        mov dx, 0
        div si
        
        push dx
        inc cx
        
        cmp ax, 0
        jne dividir2
    
    imprimir2:
    
        pop dx
        add dl, 30h
        mov ah, 2
        int 21h
        
        loop imprimir2
     
    ret

msgPedir db 0Dh, 0Ah, "Ingresar un numero: $"
msgSuma db 0Dh, 0Ah, "Suma de todos los numeros que no son iguales al objetivo: $" 
;creo el vector
numeros db 0,0,0,0,0,0