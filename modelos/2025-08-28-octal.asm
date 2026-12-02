;Ejercicio 2 (45%): Escriba un programa en assembler para ;transformar un numero binario de 8 bits
;almacenado en una variable en su equivalente octal, luego ;imprimir por pantalla el resultado.

org 100h
    ;010 101 110
    ;2   5   6
    ;izquierda
    mov al, numero
    mov cl, 6
    shr al, cl
    add al, 30h
    mov dl, al ;mostrar
    mov ah, 2 
    int 21h 
    ;medio
    mov al, numero
    mov cl, 3
    shr al, cl
    and al, 7
    add al, 30h
    mov dl, al;mostrar
    mov ah, 2 
    int 21h
    ;derecha
    mov al, numero
    and al, 7
    add al, 30h;mostrar
    mov dl, al
    mov ah, 2 
    int 21h   
    

numero db 10101110b