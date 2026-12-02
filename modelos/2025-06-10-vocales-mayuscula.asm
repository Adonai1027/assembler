; ============================================================
; MODELO 10/06/2025 (45%) - Vocales a MAYUSCULA
; ------------------------------------------------------------
; Consigna:
;   Ingresar una cadena en minuscula por pantalla e ir convirtiendo sus
;   vocales a MAYUSCULA. La carga e impresion del resultado se realizara
;   al ingresar ENTER.
; 
; Casos de prueba:
;   hola mundo -> hOlA mUndO
;   programa -> prOgrAmA
;   xyz -> xyz
; ============================================================

org 100h
    mov si, offset cadena
    
    mov dx, offset msgPide
    mov ah, 9
    int 21h
    
leer:
    mov ah, 1
    int 21h
    
    cmp al, 0Dh
    je terminar
    cmp al, 'a'
    je esVocal
    cmp al, 'e'
    je esVocal
    cmp al, 'i'
    je esVocal
    cmp al, 'o'
    je esVocal
    cmp al, 'u'
    je esVocal
    
    jmp guardar
    
esVocal:
    sub al, 20h
    
guardar:
    mov [si], al
    inc si
    
    jmp leer     
    

terminar:
    mov dl, '$'
    mov [si], dl
    
    ;msj
    mov dx, offset msgRes
    mov ah, 9
    int 21h
    ;palabra
    mov dx, offset cadena
    mov ah, 9
    int 21h
    
    ret
    
msgPide db 0Dh, 0Ah, "Ingresa un texto: $"
msgRes db 0Dh, 0Ah, "Resultado: $"
cadena db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'$'