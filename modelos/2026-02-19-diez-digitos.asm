; ============================================================
; MODELO 19/02/2026 (45%) - 10 digitos: maximo, cantidad de pares y suma
; ------------------------------------------------------------
; Consigna:
;   Utilizando interrupciones (sin libreria emu8086) desarrollar un
;   programa en assembler 8086 que permita al usuario ingresar por
;   teclado 10 digitos y luego imprima por pantalla: el valor maximo,
;   la cantidad de numeros pares de la serie y la suma de todos los
;   digitos ingresados.
; 
; Casos de prueba:
;   1 2 3 4 5 6 7 8 9 0 -> maximo 9, pares 5, suma 45
;   diez 9 -> maximo 9, pares 0, suma 90
;   diez 8 -> maximo 8, pares 10, suma 80
; ============================================================

org 100h
    mov bx, 0 ;BL SUMA | BH PARES
    mov cx, 10 ;loop
    
pedir:
    ;muestro msj por pantalla
    mov dx, offset msgPide
    mov ah, 9
    int 21h
    
    ;pido que ingrese un digito
    mov ah, 1
    int 21h
    sub al, 30h
    
    ;suma
    add bl, al  
              
    ;pares
    test al, 1 ;miro el bit 0 del digito (0 es par)
    jnz sigue ;si no me dio 0, es impar, entonces no contabilizo
    inc bh ;par:=par+1
    
sigue:
    ;maximo
    cmp al, maximo
    jbe finMax
    mov maximo, al  
    
finMax:
    loop pedir
    
    ;mensaje: maximo + numero maximo 
    mov dx, offset msgMax
    mov ah, 9
    int 21h
    
    mov dl, maximo
    add dl, 30h
    mov ah, 2
    int 21h
    
    ;mensaje: cantidad pares + cantidad 
    mov dx, offset msgPares
    mov ah, 9
    int 21h
    ;algoritmo para dividir por 10 (tiene dos digitos)
    mov ah, 0
    mov al, bh ;BH tiene los pares
    mov si, 10
    mov cx, 0
    
    dividir1:
    
    mov dx, 0
    div si
    
    push dx
    inc cx
    
    cmp ax, 0
    jne dividir1
    
    imprimir1:
    
    pop dx
    add dl, 30h
    mov ah, 2
    int 21h
    
    loop imprimir1
    
    
    ;mensaje: suma + numero 
    mov dx, offset msgSuma
    mov ah, 9
    int 21h
    ;algoritmo para dividir por 10 (tiene dos digitos)
    mov ah, 0
    mov al, bl ;BL tiene la suma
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
    
msgPide db 0Dh, 0Ah, "Ingrese un digitos: $"
msgMax db 0Dh, 0Ah, "El maximo es: $"
msgPares db 0Dh, 0Ah, "Cantidad de numeros pares: $"
msgSuma db 0Dh, 0Ah, "Suma de todos los digitos: $"
maximo db 0 ;inicializo en un valor muy chico

    
     
    