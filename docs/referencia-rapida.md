# Referencia rápida

Para tener a mano durante la práctica: operadores, saltos y los dos algoritmos de impresión de números.

## Operadores aritméticos

| Instrucción | Función | Ejemplo | Resultado en |
|---|---|---|---|
| `add` | Suma | `add ax, bx` | `ax = ax + bx` |
| `sub` | Resta | `sub bx, ax` | `bx = bx - ax` |
| `inc` | Incremento (+1) | `inc si` | registro + 1 |
| `dec` | Decremento (-1) | `dec cx` | registro - 1 |
| `mul` | Multiplicación | `mul bl` (8 bits) | `ax = al × bl` |
| `mul` | Multiplicación | `mul bx` (16 bits) | `dx:ax = ax × bx` |
| `div` | División | `div dl` (8 bits) | `al` = cociente, `ah` = resto (divide `ax`) |
| `div` | División | `div bx` (16 bits) | `ax` = cociente, `dx` = resto (divide `dx:ax`) |

El tamaño del operando decide dónde queda el resultado. Con `div` de 16 bits hay que poner `dx` en 0 antes (`mov dx, 0`); con `div` de 8 bits, `ah` en 0 (`mov ah, 0`).

## Saltos

| Salto | Significa | Salta si... |
|---|---|---|
| `je` | equal | son iguales |
| `jne` | not equal | son distintos |
| `ja` | above | el primero es mayor que el segundo |
| `jb` | below | el primero es menor que el segundo |
| `jae` | above or equal | mayor o igual |
| `jbe` | below or equal | menor o igual |

- `jmp etiqueta` salta siempre.
- Los saltos condicionales saltan solo si se cumple algo. Primero se compara con `cmp` y después se salta según el resultado.

## Imprimir un número de varios dígitos

Para un solo resultado (una suma, un máximo, una cantidad). Sirve para 1, 2, 3 o más dígitos (hasta 65535): es el mismo algoritmo. Divide por 10 una y otra vez, guarda los restos en la pila y después los saca en orden.

```asm
    ; 1) imprimí antes el mensaje (AH=9 pisa AX)
    ; 2) dejá el número en AX:
    mov ax, bx               ; si está en 16 bits (BX)
    ;   si está en 8 bits (por ejemplo BH):  mov ah, 0  /  mov al, bh

    mov si, 10               ; divisor
    mov cx, 0                ; cuenta los dígitos
dividir1:
    mov dx, 0                ; DX en 0 antes de cada div
    div si                   ; AX = AX / 10,  DX = resto (el dígito)
    push dx                  ; guardo el dígito
    inc cx
    cmp ax, 0
    jne dividir1             ; sigo hasta que el cociente sea 0
imprimir1:
    pop dx                   ; saco los dígitos en orden inverso
    add dl, 30h              ; número -> carácter
    mov ah, 2
    int 21h
    loop imprimir1
```

## Imprimir un vector de números

Un número por cada elemento del vector (ejemplo del ejercicio de copiar los distintos: `segundo` es el vector y `bl` la cantidad de elementos).

```asm
    cmp bl, 0
    je fin

    ;titulo
    mov dx, offset msgDistinto
    mov ah, 9
    int 21h

    mov si, offset segundo       ; recorro el vector de copiados
    mov ch, 0
    mov cl, bl                   ; CX = cantidad de copiados

mostrar:
    mov ah, 0
    mov al, [si]                 ; AX = elemento actual
    push cx                      ; guardo el contador del ciclo grande

    mov di, 10                   ; divisor
    mov cx, 0                    ; cuenta los digitos de este número
dividir1:
    mov dx, 0
    div di                       ; AX = AX / 10, DX = resto
    push dx                      ; guardo el DIGITO
    inc cx
    cmp ax, 0
    jne dividir1
imprimir1:
    pop dx                       ; saco el DIGITO
    add dl, 30h
    mov ah, 2
    int 21h
    loop imprimir1

    mov dl, ' '                  ; espacio entre numeros
    mov ah, 2
    int 21h

    pop cx                       ; recupero el contador del ciclo grande
    inc si
    loop mostrar

fin:
    ret
```
