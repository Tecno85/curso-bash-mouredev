# Tema 09: Cron

> Empezado el: _pendiente_

## Referencias

- Vídeo:
  - [48 - Cron Jobs](https://youtu.be/ABgLEKFhlZE?t=18088)
  - [49 - Ejercicios: Cron Jobs](https://youtu.be/ABgLEKFhlZE?t=19143)
- Apuntes de MoureDev: [17_CRON.md](https://github.com/mouredev/hello-bash-shell/blob/main/Course/17_CRON.md)

## ¿Qué es y para qué sirve?


## Sintaxis

```bash

```

## Ejemplos


## En mi Mac

<!-- Diferencias con lo que se ve en el vídeo (Linux/Warp) y cómo lo resolví. -->
- macOS puede bloquear las tareas de cron que acceden a carpetas protegidas (Documentos, Descargas...). Solución: Ajustes del Sistema → Privacidad y seguridad → Acceso total al disco → añadir `/usr/sbin/cron`.
- `crontab -e` abre vim por defecto. Para usar nano: `EDITOR=nano crontab -e`.
- macOS no guarda un log de cron sencillo: redirigir la salida de cada tarea a un archivo (`>> ~/cron.log 2>&1`) para comprobar que se ejecutó.
- Para abrir el Finder en la carpeta actual: `open .`


## Errores que cometí (y cómo los resolví)


## Dudas pendientes


## Resumen en 3 líneas

1.
2.
3.
