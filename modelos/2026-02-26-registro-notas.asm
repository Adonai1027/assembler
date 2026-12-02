; ============================================================
; MODELO 26/02/2026 (45%) - Registro academico (8 notas)
; ------------------------------------------------------------
; Consigna:
;   Realice un programa en assembler para 8086 utilizando unicamente
;   interrupciones (NO la libreria emu8086) que funcione como un pequeno
;   sistema de registro academico para un grupo de 8 alumnos.
;   El programa debe solicitar el ingreso de 8 calificaciones (numeros
;   del 0 al 9). Luego mostrar en pantalla los resultados con el
;   siguiente formato:
;     "Promedio del curso: [X]"
;     "Total de alumnos aprobados: [X]"  (nota mayor o igual que 6)
;     "La calificacion mas baja fue: [X]"
; 
; Casos de prueba:
;   7 4 9 8 6 5 3 8 -> promedio 6, aprobados 5, minima 3
; ============================================================

org 100h 
    mov bx, 0 ;BH suma los aprobados || BL suma la notas, empieza en 0
    mov cx, 8 ;CX es el contador, empieza en 8, lo uso en el loop
    
pedir:
    mov dx, offset msgPide ;para pedir nota, va a dx
    mov ah, 9 ;llamo al servicio 9: imprimir texto/cadena de texto
    int 21h ;instruccion que llama al servicio
    
    mov ah, 1 ;llamo al servicio 1: 
              ;leer una tecla y dejarlo en al (ojo que la tecla es caracter)
    int 21h
    sub al, 30h ;sub significa resta, al tiene (por ejemplo el '7') entonces 37h
                ;lo que hago es restar 30h a 37h, asi obtengo el numero 7 
                ;AL es la nota (numero)
    
    add bl, al ;suma=suma+nota
    
    cmp al, 6 ;comparo la nota con el 6
    jb sigue ;jb es jump below (el primero es menor que el segundo)
             ;si la nota es < 6 entonces no aprueba, no incremento los aprobados
             
    inc bh   ;si ejecuto esto es porque la nota es > 6
             ;sumo +1 en la variable de los aprobados    
sigue:   
    cmp al, minimo ;todos los reg estan ocupados,
                   ;uso minimo que es una variable de memoria 
                   ;la nota que tengo, es menor que el minimo?
                   
    jae finMin ;jae es jump above or equal, mayor o igual >=
               ; si nota es >= minimo, no hago nada
               
    mov minimo, al ;ejecuto esto si nota es < minimo, 
                   ;ahora el minimo tiene la nota mas baja  
finMin:
    loop pedir  ;el loop usa si o si CX
                ;CX=CX-1, Si CX <> 0 entonces vuelve a "pedir" 
    
    ;promedio
    mov dx, offset msgProm ;DX direccion del texto 
    mov ah, 9 ;servicio 9, imprimir texto
    int 21h  ;mostrar
    
    mov ah, 0 ;inicializamos AH en 0 asi luego AX va a valer BL
    mov al, bl   ;el contenido de la suma, lo copiamos a AL
    mov dl, 8 ;DL es el divisor
    div dl ; AL=AX/DL , AH=RESTO
            ;DIV siempre va a dividir el contenido de AX, por eso lo armamos previamente
    
    ;Ahora AL tiene el promedio. Para ver si quedo bien, 
    ;hay que mostrarlo en pantalla. Pero el servicio 2 imprime caracteres, 
    ;no numeros. Si le pasara un 7 directo, intentaria imprimir el caracter 
    ;con codigo 7, que no es el digito '7'.
                
    ;comprobacion: lo vuelvo a mostrar  
    
    add al, 30h ; numero -> caracter 
    mov dl, al  ;el servicio 2 imprime lo que haya en DL
    mov ah, 2   ;imprimir caracter
    int 21h 
    
    ;aprobados
    mov dx, offset msgAprob
    mov ah, 9
    int 21h
    mov dl, bh             ; aprobados
    add dl, 30h
    mov ah, 2
    int 21h
    
    ;nota baja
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