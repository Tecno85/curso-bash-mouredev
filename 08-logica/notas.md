# Tema 08: Lógica

> Empezado el: _pendiente_

## Referencias

- Vídeo:
  - [43 - Condicionales](https://youtu.be/ABgLEKFhlZE?t=15550)
  - [44 - Bucles](https://youtu.be/ABgLEKFhlZE?t=16694)
  - [45 - Funciones](https://youtu.be/ABgLEKFhlZE?t=17297)
  - [46 - Manejo básico de errores](https://youtu.be/ABgLEKFhlZE?t=17662)
  - [47 - Ejercicios: Lógica](https://youtu.be/ABgLEKFhlZE?t=18012)
- Apuntes de MoureDev: [15_LOGIC.md](https://github.com/mouredev/hello-bash-shell/blob/main/Course/15_LOGIC.md)
- Scripts de MoureDev (para comparar **después** de escribir los míos): [conditionals_script.sh](https://github.com/mouredev/hello-bash-shell/blob/main/Scripts/conditionals_script.sh) · [loops_script.sh](https://github.com/mouredev/hello-bash-shell/blob/main/Scripts/loops_script.sh) · [functions_script.sh](https://github.com/mouredev/hello-bash-shell/blob/main/Scripts/functions_script.sh) · [errors_script.sh](https://github.com/mouredev/hello-bash-shell/blob/main/Scripts/errors_script.sh)

## ¿Qué es y para qué sirve?


## Sintaxis

```bash

```

## Ejemplos


## En mi Mac

<!-- Diferencias con lo que se ve en el vídeo (Linux/Warp) y cómo lo resolví. -->
- Poner siempre las variables entre comillas: `[ -n "$name" ]`. Sin comillas, si `name` está vacía, la prueba da verdadero.
- `return` solo devuelve códigos del 0 al 255 (éxito o error). Para devolver un resultado: `echo` dentro de la función y `resultado=$(mi_funcion 3 4)` fuera (ejercicio 8).
- Errata en los apuntes: `$num -eq 0` comprueba que sea igual a **0** (no a 10).


## Errores que cometí (y cómo los resolví)


## Dudas pendientes


## Resumen en 3 líneas

1.
2.
3.
