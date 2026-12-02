# Guía de algoritmos 8086 (sin librerías)

Todo con `int 21h`, sin `emu8086.inc`. Cada algoritmo trae qué cambiar cuando lo uses en otro ejercicio.

## 1. Esqueleto de un programa

Los datos van siempre **después del `ret`**: si los ponés arriba, el procesador los ejecuta como si fueran instrucciones.

```asm
name "Nombre del programa"
org 100h

    ; ... acá van las instrucciones ...

    ret                       ; fin del programa

; ---- datos (siempre después del ret) ----
msgAlgo  db 0Dh,0Ah,"Texto: $"
numeros  db 0,0,0,0,0,0
suma     dw 0
```

**Qué cambiar:** el nombre, los mensajes y los vectores o variables que pida el ejercicio.

- `db` reserva 1 byte (valores 0 a 255). `dw` reserva 2 bytes (0 a 65535).
- Registros partidos: `AX` = `AH` + `AL`, y lo mismo con `BX`, `CX` y `DX`. `SI` y `DI` no se dividen.
- Evitá tildes y la ñ en los mensajes: la consola del emulador puede mostrarlas mal.

## 2. Imprimir un mensaje

```asm
    mov dx, offset msgAlgo   ; DX = dirección del texto
    mov ah, 9                ; servicio "imprimir texto"
    int 21h

; en la zona de datos:
msgAlgo db 0Dh,0Ah,"Texto a mostrar: $"
```

**Qué cambiar:** el nombre de la etiqueta (`msgAlgo`) y el texto.

- El texto **siempre termina en `$`** (no se muestra).
- `0Dh,0Ah` al principio baja a una línea nueva. Sacalos si querés seguir en la misma línea.
- Cada mensaje necesita su propia etiqueta (`msgPide`, `msgSuma`, etc.).
- **`AH=9` pisa `AH` y `DX`.** Si tenés un número en `AX`, imprimí el mensaje antes de cargarlo.

## 3. Imprimir un dígito o un carácter

Solo para valores de **0 a 9**. Para más de un dígito, ver la sección 6.

```asm
    mov dl, maximo           ; valor a mostrar (0 a 9)
    add dl, 30h              ; número -> carácter ASCII
    mov ah, 2                ; servicio "imprimir un carácter"
    int 21h
```

**Qué cambiar:** la primera línea. El valor puede salir de un registro (`mov dl, bh`), de una variable (`mov dl, maximo`) o de otro registro de 8 bits (`mov dl, al`).

Otros usos del mismo servicio:

```asm
    mov dl, 'A'              ; un carácter fijo, sin sumar 30h
    mov ah, 2
    int 21h

    mov dl, 0Dh              ; salto de línea a mano (2 llamadas)
    mov ah, 2
    int 21h
    mov dl, 0Ah
    mov ah, 2
    int 21h
```

Regla: se suma `30h` cuando se **muestra** un número, y se resta `30h` cuando se **lee** uno.

## 4. Leer un dígito del teclado

```asm
    mov ah, 1                ; servicio "leer una tecla"
    int 21h                  ; AL = carácter (por ejemplo '7' = 37h)
    sub al, 30h              ; AL = número (7)
```

**Qué cambiar:** lo que hacés con `AL` después: sumarlo (`add bl, al`), compararlo (`cmp al, 6`), guardarlo en un vector (`mov [si], al`), etc.

- La tecla ya se ve en pantalla (el servicio la repite solo).
- Si tenés que pedirlo varias veces, ponelo dentro de un `loop` con el mensaje de pedido (sección 2).
- `int 21h` con `AH=1` modifica `AL` y `AH`. No toca `BX`, `CX`, `SI` ni `DI`.

## 5. Leer un número de dos dígitos

Idea: número = decenas × 10 + unidades. Con `47`: 4 × 10 + 7.

```asm
    mov ah, 1
    int 21h                  ; tecla de las decenas
    sub al, 30h              ; AL = 4
    mov bl, 10
    mul bl                   ; AX = AL × BL = 40 (queda en AL)
    mov bh, al               ; guardo las decenas en BH

    mov ah, 1
    int 21h                  ; tecla de las unidades
    sub al, 30h              ; AL = 7
    add al, bh               ; AL = 7 + 40 = 47
```

**Qué cambiar:**

- `BL` y `BH` son los registros de trabajo. Si los usás para otra cosa en tu ejercicio, cambiá por otros libres.
- Qué hacer con `AL` al final: guardarlo en un vector, sumarlo, etc.

Limitaciones:

- Hay que ingresar **siempre dos teclas** (`07`, no `7`).
- `mul bl` toma `AL`, lo multiplica por `BL` y deja el resultado en `AX`. Se puede multiplicar por un registro o una variable, no por un número directo.
- Con dos dígitos el máximo es 99, que entra en un byte.

## 6. Imprimir un número de varios dígitos

Sirve para 1, 2, 3 o más dígitos (hasta 65535): es el mismo algoritmo. Divide por 10 una y otra vez, guarda los restos en la pila y después los saca en orden.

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

**Qué cambiar:**

- De dónde sale el número (`mov ax, ...`).
- Si lo usás más de una vez, **las etiquetas no se pueden repetir**: la segunda copia usa `dividir2` e `imprimir2`.

Cuidados:

- El divisor es `SI`, así **no se pisa `BX`**, donde suelen quedar guardados resultados. Es `div si`, **no** `div bl`: `div bl` es una división de 8 bits con otro divisor.
- El algoritmo usa `AX`, `CX`, `DX` y `SI`. Si necesitás alguno de ellos después, guardalo antes.
- Si el valor es seguro de un solo dígito (0 a 9), alcanza con la sección 3.

## 6b. Imprimir un vector de números (ciclo grande + algoritmo)

La sección 6 imprime **un** número. Para imprimir **un número por cada elemento** de un vector, el mismo algoritmo se mete dentro de un ciclo grande (`mostrar`).

```asm
    mov si, offset valores   ; SI = puntero al vector
    mov ch, 0
    mov cl, bl               ; CX = cantidad de elementos (aquí viene de BL)

mostrar:
    mov ah, 0
    mov al, [si]             ; AX = elemento actual
    push cx                  ; GUARDO el contador del ciclo grande

    mov di, 10               ; divisor en DI (SI es el puntero al vector)
    mov cx, 0                ; cuenta los dígitos de ESTE número
dividir1:
    mov dx, 0
    div di
    push dx                  ; guardo el DÍGITO
    inc cx
    cmp ax, 0
    jne dividir1
imprimir1:
    pop dx                   ; saco el DÍGITO
    add dl, 30h
    mov ah, 2
    int 21h
    loop imprimir1

    mov dl, ' '              ; espacio entre números
    mov ah, 2
    int 21h

    pop cx                   ; RECUPERO el contador del ciclo grande
    inc si                   ; siguiente elemento
    loop mostrar
```

**Qué cambia respecto de la sección 6:**

| | Sección 6 (un número) | 6b (un vector) |
| --- | --- | --- |
| Cómo llega el número a `AX` | `mov ax, bx` | `mov ah, 0` y `mov al, [si]` |
| Ciclo grande | no hay | `mostrar:` ... `loop mostrar` |
| Proteger el contador | no hace falta | `push cx` antes y `pop cx` después |
| Divisor | `SI` | `DI` (porque `SI` es el puntero) |
| Entre números | nada | un espacio |
| Avanzar | nada | `inc si` |

Dos usos de la pila que no hay que confundir: `push dx` / `pop dx` guardan los **dígitos** del número actual; `push cx` / `pop cx` guardan el **contador del ciclo grande**, una vez por elemento.

**Cuándo usar este algoritmo:** cuando el número a imprimir puede tener 10 o más (más de un dígito). Para valores seguros de 0 a 9 alcanza con `add dl, 30h` (sección 3). Si hay dudas, usarlo igual: con un dígito también funciona. Para texto o caracteres no se usa: se imprimen directo.

## 7. Vectores

Un vector es una fila de bytes seguidos en memoria. `SI` (o `BX`) funciona como puntero.

```asm
; datos:
numeros db 4,9,2,7,5,8,1          ; vector con valores
vacio   db 0,0,0,0,0,0            ; vector para llenar

; código:
    mov si, offset numeros        ; SI apunta al primer elemento
    mov al, [si]                  ; LEER: AL = elemento actual
    mov [si], al                  ; ESCRIBIR: guarda AL en el elemento actual
    inc si                        ; AVANZAR al siguiente elemento
    mov dl, [si+5]                ; elemento 5 lugares más adelante
```

| Posición | Con `SI` al inicio del vector |
| --- | --- |
| 1.ª | `[si]` |
| 2.ª | `[si+1]` |
| 3.ª | `[si+2]` |
| n-ésima | `[si+n-1]` |

Plantilla para recorrer todo el vector:

```asm
    mov si, offset numeros        ; SI al inicio (siempre antes del ciclo)
    mov cx, 7                     ; cantidad de elementos
recorrer:
    mov al, [si]                  ; elemento actual
    ; ... lo que haya que hacer con AL ...
    inc si
    loop recorrer
```

**Qué cambiar:** el nombre del vector, `mov cx, <cantidad>` y el cuerpo del ciclo.

Cuidados:

- `mov si, offset numeros` va **antes** del ciclo. Dentro del ciclo reinicia el puntero en cada vuelta.
- Si después de llenar el vector querés volver a recorrerlo, hay que repetir `mov si, offset numeros`: `SI` quedó apuntando al final.
- Con `[si]` se accede al **contenido**. `SI` solo es la **dirección**.
- Si llenás el vector con una lectura, guardá e incrementá **dentro** del ciclo: `mov [si], al` e `inc si`.

## 8. Ciclos con loop y sumas

```asm
    mov cx, 10               ; cantidad de repeticiones
    mov bx, 0                ; acumulador en 0 (BH y BL)
ciclo:
    ; ... cuerpo: se ejecuta 10 veces ...
    loop ciclo               ; CX = CX - 1; si CX no es 0, vuelve a "ciclo"
```

- `loop` siempre cuenta con **`CX` completo** (16 bits). Cargalo con `mov cx, n`, no con `mov cl, n`.
- No uses `CX` para otra cosa dentro del ciclo.
- Para un ciclo con condición a mano: `dec cx` y `jnz etiqueta` hacen lo mismo que `loop`.
- Todo acumulador se **inicializa en 0** antes del ciclo (`mov bx, 0`).

### Sumar en 8 bits o en 16 bits

```asm
; 8 bits (la suma no pasa de 255):
    add bl, al               ; BL = BL + AL

; 16 bits (la suma puede pasar de 255):
    mov ah, 0                ; AX = AL (parte alta en 0)
    add bx, ax               ; BX = BX + AX
```

**Cómo decidir:** máximo de cada elemento × cantidad de elementos. Si supera 255, usar 16 bits. Ejemplo: cinco números de dos dígitos pueden sumar hasta 495, así que no entran en `BL`.

### Dividir (por ejemplo para un promedio)

```asm
    mov ah, 0
    mov al, bl               ; AX = suma
    mov dl, 8                ; divisor (un registro, no un número directo)
    div dl                   ; AL = cociente, AH = resto
```

**Qué cambiar:** el valor del divisor (cantidad de elementos). La división es entera: se descarta el resto.

## 9. Comparar y saltar

Primero `cmp a, b` y después un salto. Todos estos saltos tratan los números **sin signo**, que es lo que alcanza para dígitos y notas.

| Salto | Salta si... (después de `cmp a, b`) |
| --- | --- |
| `je` | `a` = `b` |
| `jne` | `a` ≠ `b` |
| `ja` | `a` > `b` |
| `jae` | `a` ≥ `b` |
| `jb` | `a` < `b` |
| `jbe` | `a` ≤ `b` |
| `jz` / `jnz` | el último resultado dio cero / no dio cero |
| `jmp` | siempre |

### Pares e impares

```asm
    test al, 1               ; mira el bit 0 (0 si es par). NO modifica AL
    jnz impar                ; no dio 0: es impar
    inc bh                   ; es par: cuento
impar:
```

Para contar impares, se invierte el salto: `jz` en lugar de `jnz`. Usá `test`, no `and`: `and` guarda el resultado y pisa el registro.

### Contar los que cumplen algo (por ejemplo "aprobados": nota ≥ 6)

```asm
    cmp al, 6
    jb sigue                 ; si es menor que 6, no cuento
    inc bh                   ; 6 o más: cuento
sigue:
```

### Mayor y menor de una serie

```asm
; datos:  maximo db 0   (empieza en el valor más bajo posible)
;         minimo db 9   (empieza en el valor más alto posible)

    cmp al, maximo
    jbe finMax               ; si nota <= maximo, no cambia
    mov maximo, al
finMax:

    cmp al, minimo
    jae finMin               ; si nota >= minimo, no cambia
    mov minimo, al
finMin:
```

**Qué cambiar:** los valores iniciales. Para números de dos dígitos, `minimo` arranca en 99 en vez de 9 (el valor más alto posible). Si hay valores de hasta 255, arranca en 255.

### Mayor y segundo mayor

```asm
; datos:  mayor db 0   /   segundo db 0

    mov bx, offset numeros
    mov cx, 7                ; cantidad de elementos
recorrer:
    mov al, [bx]
    cmp al, mayor
    jbe verificar_segundo    ; si no supera al mayor, ver el segundo
    mov dl, mayor            ; nuevo mayor: el anterior pasa a ser segundo
    mov segundo, dl
    mov mayor, al
    jmp continuar
verificar_segundo:
    cmp al, segundo
    jbe continuar
    mov segundo, al
continuar:
    inc bx
    loop recorrer
```

Para menor y segundo menor: valores iniciales altos y saltos invertidos (`jae` en lugar de `jbe`).

### Ordenar (método burbuja)

```asm
    mov si, 6                ; pasadas = cantidad de elementos - 1 (7 elementos)
pasada_externa:
    mov bx, offset numeros
    mov cx, 6                ; comparaciones por pasada = cantidad - 1
pasada_interna:
    mov al, [bx]
    mov dl, [bx+1]
    cmp al, dl
    jbe no_cambia            ; ASCENDENTE. Para DESCENDENTE usar: jae no_cambia
    mov [bx], dl             ; intercambio
    mov [bx+1], al
no_cambia:
    inc bx
    loop pasada_interna
    dec si
    jnz pasada_externa
```

**Qué cambiar:** los dos `6` (cantidad de elementos menos 1), el nombre del vector, y el salto según el orden. **Dejá solo uno** de los dos saltos: ponerlos juntos anula el intercambio.

## 10. Errores frecuentes y checklist

Errores que ya aparecieron al practicar:

| Error | Qué pasa | Solución |
| --- | --- | --- |
| Datos arriba del código | El procesador ejecuta los datos como instrucciones | Datos después del `ret` |
| Falta el `ret` | Sigue ejecutando los mensajes y variables | `ret` al final del código |
| `and bl, 1` para ver si es par | Pisa el registro y se pierde la suma | `test al, 1` sobre el dígito |
| `mov al, bx` | Tamaños distintos: copia valores equivocados | `mov al, bl` o `mov al, bh` |
| `div bl` cuando el divisor está en `SI` | Divide por otro valor | `div si` |
| Imprimir un mensaje con `AH=9` después de cargar `AX` | `AH` y `DX` se pisan | Mensaje primero, valor en `AX` después |
| `mov si, offset vector` dentro del ciclo | `SI` vuelve al inicio en cada vuelta | Antes del ciclo |
| No reiniciar `SI` para recorrer de nuevo | `SI` quedó al final del vector | Repetir `mov si, offset vector` |
| `mov cl, n` con `loop` | `CH` puede tener basura | `mov cx, n` |
| Sumar en `BL` sin ver el máximo | Se pasa de 255 y da un valor equivocado | Usar `BX` y `mov ah, 0` |
| Etiquetas repetidas | Error al ensamblar | `dividir1` y `dividir2`, etc. |
| Imprimir un número sin `+30h` | Sale otro carácter | `add dl, 30h` |
| Ingresar `7` en vez de `07` | Se descuadra la lectura | Siempre dos teclas |

Checklist antes de entregar:

- [ ] ¿Está el `ret` y los datos después?
- [ ] ¿Todos los acumuladores arrancan en 0 y los mínimos/máximos en el valor correcto?
- [ ] ¿Se resta `30h` al leer y se suma al imprimir?
- [ ] ¿Los resultados pueden pasar de 255 o de un dígito?
- [ ] ¿Ninguna instrucción pisa un registro que todavía necesito (`AX` y `DX` con `int 21h`, `CX` con `loop`)?
- [ ] ¿Los tamaños coinciden (8 bits con 8 bits, 16 con 16)?
- [ ] ¿Probé los casos límite (todos iguales, todos 9, lo más grande y lo más chico)?
- [ ] ¿No usé ninguna librería (`emu8086.inc`, `print`, `scan_num`, `print_num`)?
- [ ] ¿Comenté las líneas clave?
