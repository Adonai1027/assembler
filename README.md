# Assembler 8086 (emu8086): práctica para el parcial

Ejercicios resueltos, guía de algoritmos reutilizables y material de la cátedra para **Arquitectura de Computadoras** (UTN FRRe), tema 8086 en **emu8086**.

Regla general del parcial: **sin librerías** (`emu8086.inc`, `print`, `scan_num`, `print_num`). Todo con interrupciones `int 21h`.

## Contenido

```
ejercicios/   un .asm por ejercicio, con la consigna en los comentarios
docs/         guía de algoritmos, tips y la explicación de la pila
catedra/      material original de la cátedra (ejemplos, resúmenes)
```

## Ejercicios

Cada archivo empieza con la consigna, los casos de prueba y los conceptos que practica.

| # | Archivo | De qué trata | Estado |
|---|---|---|---|
| 01 | [`01-contar-pares.asm`](ejercicios/01-contar-pares.asm) | Contar pares en un vector fijo | Sin probar |
| 02 | [`02-registro-notas.asm`](ejercicios/02-registro-notas.asm) | 8 notas: promedio, aprobados, nota más baja (modelo 26/02/26) | Probado por partes |
| 03 | [`03-diez-digitos.asm`](ejercicios/03-diez-digitos.asm) | 10 dígitos: máximo, cantidad de pares y suma | Probado |
| 04 | [`04-numeros-objetivo.asm`](ejercicios/04-numeros-objetivo.asm) | 5 números de dos dígitos + objetivo: suma de los distintos | Probado |
| 05 | [`05-binaria-a-FV.asm`](ejercicios/05-binaria-a-FV.asm) | Cadena binaria a vector de `F` y `V` | Sin confirmar |
| 06 | [`06-productoria.asm`](ejercicios/06-productoria.asm) | Productoria de los mayores a 5, con parciales | Sin probar |
| 07 | [`07-valores-ascii.asm`](ejercicios/07-valores-ascii.asm) | Valores ASCII de una cadena hasta Enter | Probado |
| 08 | [`08-reverso-cadena.asm`](ejercicios/08-reverso-cadena.asm) | Reverso de una cadena terminada en `$` | Sin confirmar |
| 09 | [`09-digitos-y-caracteres.asm`](ejercicios/09-digitos-y-caracteres.asm) | Separar dígitos y otros caracteres (10 teclas) | Sin confirmar |
| 10 | [`10-copiar-diferentes.asm`](ejercicios/10-copiar-diferentes.asm) | Copiar los elementos distintos a uno ingresado | Sin confirmar |
| 11 | [`11-vocales-mayuscula.asm`](ejercicios/11-vocales-mayuscula.asm) | Vocales a mayúscula hasta Enter | Probado |

"Sin confirmar" y "Sin probar" significa que la solución está armada pero no fue verificada corriendo en emu8086: correrla antes de darla por buena.

## Documentación

- [`docs/guia-algoritmos-8086.md`](docs/guia-algoritmos-8086.md): los algoritmos que más se repiten (imprimir mensaje, leer dígito, número de dos dígitos, imprimir números de varios dígitos, vectores, ciclos, comparaciones, mayor/menor, burbuja), cada uno con **qué cambiar** y una lista de errores frecuentes.
- [`docs/pila-push-pop.md`](docs/pila-push-pop.md): cómo funciona `push`/`pop`, con un ejemplo trazado.
- [`docs/tips-catedra.txt`](docs/tips-catedra.txt): tips que pasaron sobre practicar sin librerías y esquemas de mayor/menor y burbuja.

## Cómo usar un ejercicio

1. Abrir el `.asm` en emu8086.
2. **Emulate** y después **Run** (o **Single Step** para ver los registros).
3. Probar con los casos de la cabecera.

## Los errores que más aparecen

- Datos arriba del código, o falta el `ret` al final.
- `and` en lugar de `test` para mirar un bit (el `and` pisa el registro).
- Tamaños mezclados (`mov al, bx`) o sumar en 8 bits cuando el resultado pasa de 255.
- `int 21h` con `AH=9` pisa `AX` y `DX`; el algoritmo de imprimir usa `CX`, `DX` y el divisor.
- El `loop` vuelve a una etiqueta que también reinicia los registros.
- `loop` cuenta con `CX` completo: `mov cx, n`, no `mov cl, n`.

El detalle de cada uno está en la sección 10 de la guía.

## Material de la cátedra

`catedra/` contiene los archivos de ejemplo, resúmenes de instrucciones y directivas y ejercicios resueltos que entregó la cátedra. Son material de estudio de la materia: si el repo es público, conviene revisar si corresponde dejarlos.
