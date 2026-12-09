# Assembler 8086 (emu8086): práctica para el parcial

Modelos de parcial resueltos, guía de algoritmos reutilizables y material de la cátedra para **Arquitectura de Computadoras** (UTN FRRe), tema 8086 en **emu8086**.

Regla general del parcial: **sin librerías** (`emu8086.inc`, `print`, `scan_num`, `print_num`). Todo con interrupciones `int 21h`.

## Contenido

```
modelos/    un .asm por modelo de parcial (nombre = fecha), con la consigna en los comentarios
practica/   ejercicios armados para practicar, sin fecha de modelo
docs/       guía de algoritmos, tips y la explicación de la pila
catedra/    material original de la cátedra (ejemplos, resúmenes)
```

## Modelos de parcial

Ordenados por fecha. Cada archivo empieza con la consigna y los casos de prueba.

| Fecha | Archivo | De qué trata |
|---|---|---|
| 22/02/2024 | [`2024-02-22-binaria-a-FV.asm`](modelos/2024-02-22-binaria-a-FV.asm) | Cadena binaria a vector de `F` y `V` |
| 19/12/2024 | [`2024-12-19-copiar-diferentes.asm`](modelos/2024-12-19-copiar-diferentes.asm) | Copiar los elementos distintos a uno ingresado |
| 20/02/2025 | [`2025-02-20-digitos-y-caracteres.asm`](modelos/2025-02-20-digitos-y-caracteres.asm) | Separar dígitos y otros caracteres (10 teclas) |
| 27/02/2025 | [`2025-02-27-reverso-cadena.asm`](modelos/2025-02-27-reverso-cadena.asm) | Reverso de una cadena terminada en `$` |
| 10/06/2025 | [`2025-06-10-vocales-mayuscula.asm`](modelos/2025-06-10-vocales-mayuscula.asm) | Vocales a mayúscula hasta Enter |
| 18/12/2025 | [`2025-12-18-valores-ascii.asm`](modelos/2025-12-18-valores-ascii.asm) | Valores ASCII de una cadena hasta Enter |
| 19/02/2026 | [`2026-02-19-diez-digitos.asm`](modelos/2026-02-19-diez-digitos.asm) | 10 dígitos: máximo, cantidad de pares y suma |
| 26/02/2026 | [`2026-02-26-registro-notas.asm`](modelos/2026-02-26-registro-notas.asm) | 8 notas: promedio, aprobados, nota más baja |
| 05/03/2026 | [`2026-03-05-numeros-objetivo.asm`](modelos/2026-03-05-numeros-objetivo.asm) | 5 números de dos dígitos + objetivo: suma de los distintos |
| xx/06/2026 | [`2026-06-xx-palindromo.asm`](modelos/2026-06-xx-palindromo.asm) | Verificar si una cadena ingresada es palíndromo |
| 20/10/2026 | [`2026-10-20-suma-resta-digitos.asm`](modelos/2026-10-20-suma-resta-digitos.asm) | Dígitos consecutivos hasta `+` o `-`: suma o resta |

## Práctica

| Archivo | De qué trata | Estado |
|---|---|---|
| [`practica/contar-pares.asm`](practica/contar-pares.asm) | Contar pares en un vector fijo | Sin probar |
| [`practica/productoria.asm`](practica/productoria.asm) | Productoria de los mayores a 5, con resultados parciales (consigna de un modelo cuya fecha falta anotar) | Sin probar |

"Sin probar" significa que la solución está armada pero no se corrió en emu8086: correrla antes de darla por buena.

## Documentación

- [`docs/guia-algoritmos-8086.md`](docs/guia-algoritmos-8086.md): los algoritmos que más se repiten (imprimir mensaje, leer dígito, número de dos dígitos, imprimir números de varios dígitos, vectores, ciclos, comparaciones, mayor/menor, burbuja), cada uno con **qué cambiar** y una lista de errores frecuentes.
- [`docs/referencia-rapida.md`](docs/referencia-rapida.md): tablas de operadores y saltos y los dos algoritmos de impresión de números, para tener a mano.
- [`docs/pila-push-pop.md`](docs/pila-push-pop.md): cómo funciona `push`/`pop`, con un ejemplo trazado.
- [`docs/tips-catedra.txt`](docs/tips-catedra.txt): tips sobre practicar sin librerías y esquemas de mayor/menor y burbuja.

## Cómo usar un archivo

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
- Un registro usado para dos cosas (por ejemplo `BL` de multiplicador y después de contador) sin reinicializarlo.

El detalle de cada uno está en la sección 10 de la guía.

## Material de la cátedra

`catedra/` contiene los archivos de ejemplo, resúmenes de instrucciones y directivas y ejercicios resueltos que entregó la cátedra. Son material de estudio de la materia: si el repo es público, conviene revisar si corresponde dejarlos.
