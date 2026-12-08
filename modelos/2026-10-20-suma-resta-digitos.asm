; ============================================================
; MODELO 20/10/2026 (45%) - Suma o resta de digitos ingresados
; ------------------------------------------------------------
; Consigna:
;   Realizar un programa assembler 8086 que permita ingresar
;   digitos de manera consecutiva. Cuando el ultimo ingreso
;   corresponda a un signo + (mas) o un - (menos), el programa
;   realizara la operacion indicada sobre los valores ingresados
;   devolviendo el resultado por pantalla. Utilice solamente
;   interrupciones (NO libreria emu8086).
; 
; Casos de prueba:
;   5 3 2 + -> 10
;   9 4 2 - -> 3 (se calcula 9-4-2)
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
     
    cmp al, '-' ;puso - ? 
    je resta  ;si toco -, dejo de leer
    cmp al, '+' 
    je suma  
    
    cmp al, '0'
    jb leer
    cmp al, '9'
    ja leer
    cmp bl, 20
    je leer
    
    sub al, 30h ;a valor        
    mov [si], al ; guardo
    inc si
    inc bl ;cuento caracteres
    jmp leer ;sigo leyendo

suma:
    cmp bl, 0
    je fin
    
    mov si, offset cadena
    
    mov ch, 0
    mov cl, bl
    mov bx, 0 ;bx guardo el resultado
    
sumatoria:
    mov ah, 0
    mov al, [si]
    add bx, ax
    inc si
    loop sumatoria
    jmp mostrar 

resta:
    cmp bl, 0
    je fin
    
    mov si, offset cadena
    
    mov ch, 0
    mov cl, bl
    mov bh, 0 ;bx guardo el resultado
    mov bl, [si]
    inc si
    dec cx
    jcxz mostrar
    
op_resta:
    mov ah, 0
    mov al, [si]
    sub bx, ax
    inc si
    loop op_resta
        
mostrar:
    mov dx, offset msgRes
    mov ah, 9 
    int 21h
    
    cmp bx, 0
    jge positivo
    mov dl, '-'
    mov ah, 2
    int 21h
    neg bx
    
positivo:
    mov ax, bx
    mov di, 10
    mov cx, 0
                    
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
  
fin:             
    ret
    
msgPide db 0Dh, 0Ah, "Ingresar numeros y terminar con + o -: $"
msgRes db 0Dh, 0Ah, "Resultado: $"
cadena db 20 dup(0)