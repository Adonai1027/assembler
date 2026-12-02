; ============================================================
; EJERCICIO 02 - Registro academico (8 notas)
; ------------------------------------------------------------
; Consigna (modelo de final 26/02/26, Ejercicio 2, 45%):
;   Realice un programa en assembler para 8086 utilizando
;   unicamente interrupciones (NO la libreria emu8086) que
;   funcione como un pequeno sistema de registro academico
;   para un grupo de 8 alumnos.
;   El programa debe solicitar el ingreso de 8 calificaciones
;   (numeros del 0 al 9). Luego mostrar en pantalla los
;   resultados con el siguiente formato:
;     "Promedio del curso: [X]"
;     "Total de alumnos aprobados: [X]"  (nota >= 6)
;     "La calificacion mas baja fue: [X]"
;
; Casos: 7 4 9 8 6 5 3 8 -> promedio 6, aprobados 5, minima 3
; Estado: probado por partes en emu8086
; Conceptos: loop, acumulador, cmp/jb, minimo, div, +30h
; ============================================================
name "Registro academico"
org 100h

    mov bx, 0              ; BH = aprobados, BL = suma
    mov cx, 8              ; 8 notas

pedir:
    mov dx, offset msgPide
    mov ah, 9
    int 21h

    mov ah, 1              ; leo una nota
    int 21h
    sub al, 30h            ; AL = nota (numero)

    add bl, al             ; suma = suma + nota

    cmp al, 6              ; aprobo?
    jb sigue
    inc bh                 ; si: aprobados + 1
sigue:

    cmp al, minimo         ; es menor que el minimo guardado?
    jae finMin
    mov minimo, al         ; si: nuevo minimo
finMin:

    loop pedir

    ; ---- promedio ----
    mov dx, offset msgProm
    mov ah, 9
    int 21h
    mov ah, 0
    mov al, bl             ; AX = suma
    mov dl, 8
    div dl                 ; AL = suma / 8
    add al, 30h
    mov dl, al
    mov ah, 2
    int 21h

    ; ---- aprobados ----
    mov dx, offset msgAprob
    mov ah, 9
    int 21h
    mov dl, bh             ; aprobados
    add dl, 30h
    mov ah, 2
    int 21h

    ; ---- nota mas baja ----
    mov dx, offset msgMin
    mov ah, 9
    int 21h
    mov dl, minimo
    add dl, 30h
    mov ah, 2
    int 21h

    ret

msgPide  db 0Dh,0Ah,"Ingrese nota (0-9): $"
msgProm  db 0Dh,0Ah,"Promedio del curso: $"
msgAprob db 0Dh,0Ah,"Total de alumnos aprobados: $"
msgMin   db 0Dh,0Ah,"La calificacion mas baja fue: $"
minimo   db 9
