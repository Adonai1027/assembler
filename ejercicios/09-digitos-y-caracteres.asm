; ============================================================
; EJERCICIO 09 - Separar digitos y otros caracteres (10 teclas)
; ------------------------------------------------------------
; Consigna (Ejercicio 3, 45%):
;   Realizar un programa Assembler 8086 que permita ingresar por
;   teclado 10 caracteres y separe en dos vectores. Colocar en
;   un vector los digitos y en otro vector, el resto de los
;   caracteres. Al finalizar debera imprimir el vector de
;   numeros. Se solicita: codificar el programa en lenguaje
;   Assembler para el 8086.
;
; Casos:
;   a1b2c3d4e5 -> digitos 12345 | caracteres abcde
;   1234567890 -> digitos 1234567890 | caracteres (vacio)
; Estado: SIN CONFIRMAR en emu8086 (version corregida)
; Nota: el enunciado pide imprimir el vector de numeros; aqui
;   se imprimen los dos para comprobar.
; Conceptos: el loop va UNA vez por tecla, en el punto donde
;            los dos caminos se juntan; los vectores se cierran
;            con '$' justo despues del ultimo guardado
; ============================================================
name "Digitos y caracteres"
org 100h

    mov si, offset digito    ; SI avanza en el vector de digitos
    mov di, offset caracter  ; DI avanza en el vector de caracteres
    mov cx, 10               ; 10 teclas en total

    mov dx, offset msgPide
    mov ah, 9
    int 21h

leer:
    mov ah, 1
    int 21h                  ; AL = tecla

    cmp al, '0'
    jb esCaracter            ; menor que '0': no es digito
    cmp al, '9'
    ja esCaracter            ; mayor que '9': no es digito

    mov [si], al             ; es digito
    inc si
    jmp siguiente            ; salto por encima del otro caso

esCaracter:
    mov [di], al             ; no es digito
    inc di

siguiente:
    loop leer                ; UNA vez por tecla

    mov dl, '$'              ; cierro cada vector tras el ultimo
    mov [si], dl
    mov [di], dl

    mov dx, offset msgDig
    mov ah, 9
    int 21h
    mov dx, offset digito
    mov ah, 9
    int 21h

    mov dx, offset msgCar
    mov ah, 9
    int 21h
    mov dx, offset caracter
    mov ah, 9
    int 21h

    ret

msgPide  db 0Dh,0Ah,"Ingresar 10 caracteres: $"
msgDig   db 0Dh,0Ah,"Digitos: $"
msgCar   db 0Dh,0Ah,"Caracteres: $"
digito   db 0,0,0,0,0,0,0,0,0,0,'$'
caracter db 0,0,0,0,0,0,0,0,0,0,'$'
