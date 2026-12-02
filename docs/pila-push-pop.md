# La pila: `push` y `pop`

La pila funciona como una **pila de platos**: lo último que apilás con `push` es lo primero que sacás con `pop` (LIFO, *last in, first out*).

## Ejemplo trazado

```asm
mov ax, 20
push ax
mov dx, 30
push dx
pop ax
add ax, ax
pop ax
add ax, ax
```

El tope de la pila se escribe a la derecha.

| Instrucción | `AX` | `DX` | Pila | Qué pasó |
|---|---|---|---|---|
| `mov ax, 20` | 20 | ? | `[ ]` | `AX` vale 20 |
| `push ax` | 20 | ? | `[20]` | copia `AX` a la pila |
| `mov dx, 30` | 20 | 30 | `[20]` | `DX` vale 30 |
| `push dx` | 20 | 30 | `[20, 30]` | apila el 30 encima del 20 |
| `pop ax` | **30** | 30 | `[20]` | saca el de arriba (30) y lo deja en `AX` |
| `add ax, ax` | **60** | 30 | `[20]` | `AX = 30 + 30` |
| `pop ax` | **20** | 30 | `[ ]` | saca el 20 y lo deja en `AX`, **pisando el 60** |
| `add ax, ax` | **40** | 30 | `[ ]` | `AX = 20 + 20` |

Resultado final: `AX = 40` y `DX = 30`.

## Qué recordar

- `push` **copia** el valor a la pila; el registro sigue valiendo lo mismo.
- `pop` saca el valor **de arriba** y lo deja en el registro indicado; ese registro pierde lo que tenía.
- Se saca en orden **inverso** al que se apiló.
- Cada `push` tiene que tener su `pop`, si no la pila queda desbalanceada.

## Dónde se usa

1. **Imprimir números:** se apilan los dígitos (salen de derecha a izquierda) y se sacan al revés, para imprimirlos de izquierda a derecha.
2. **Proteger un registro** antes de algo que lo pisa: `push cx` ... `pop cx` (típico cuando el algoritmo de imprimir usa `CX` y hay un `loop` afuera).
3. **Intercambiar dos registros:**

```asm
push ax
push bx
pop ax      ; AX recibe lo que era BX
pop bx      ; BX recibe lo que era AX
```

## Para practicar

¿Cuánto valen `AX` y `BX` al final? Resolvelo a mano y comprobalo en el emulador:

```asm
mov ax, 5
mov bx, 8
push ax
push bx
push ax
pop bx
pop ax
pop bx
```
