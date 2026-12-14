# Curso de Bash · MoureDev

Mis apuntes, ejemplos y ejercicios del curso de Bash de MoureDev.
Un tema por carpeta, con mi propio resumen y código.

## El curso

- Vídeo completo: [Curso de Bash/Shell, terminal y línea de comandos](https://youtu.be/ABgLEKFhlZE)
- Repositorio oficial: [mouredev/hello-bash-shell](https://github.com/mouredev/hello-bash-shell)

Los enunciados de los ejercicios vienen de ese repositorio (licencia Apache 2.0).
Las notas, los ejemplos y las soluciones son míos.

## Estructura

```
curso-bash-mouredev/
├── README.md               ← este índice
├── CHEATSHEET.md           ← chuleta rápida de comandos y sintaxis
├── nuevo-tema.sh           ← crea un tema extra (fuera del curso)
├── plantillas/             ← plantillas de notas y de script
├── NN-nombre-tema/         ← un bloque del curso
│   ├── notas.md            ← resumen con mis palabras + enlaces al vídeo
│   ├── ejemplos/           ← scripts del vídeo, reescritos y comentados por mí
│   └── ejercicios/
│       ├── enunciados.md   ← ejercicios del curso
│       ├── soluciones.md   ← mis soluciones con comandos
│       └── 01.sh, 02.sh…   ← mis soluciones que son scripts
└── proyectos/              ← scripts "reales" que combinan varios temas
```

## Cómo trabajo cada bloque

1. Abrir `notas.md` del tema y poner la fecha de inicio. En el índice, cambiar el estado a **En curso**.
2. Ver las lecciones (enlaces en "Referencias"), prestando atención y escribiendo poco.
3. Reescribir los ejemplos en `ejemplos/`, sin copiar y pegar.
4. Escribir `notas.md` con mis palabras, incluido "En mi Mac".
5. Resolver `ejercicios/enunciados.md` **antes** de ver la lección de ejercicios del vídeo.
6. Pasar lo clave a `CHEATSHEET.md`.
7. Cambiar el estado a **Hecho** y guardar: `git add . && git commit -m "Tema NN: nombre"`

Cada 3 o 4 temas: un mini proyecto en `proyectos/`.

## Índice de temas

| Nº | Tema | Estado |
|----|------|--------|
| 00 | [Entorno: terminal, shell y configuración](00-entorno/notas.md) | Hecho |
| 01 | [Primeros pasos](01-primeros-pasos/notas.md) | Pendiente |
| 02 | [Gestión de archivos](02-gestion-de-archivos/notas.md) | Pendiente |
| 03 | [Comandos avanzados](03-comandos-avanzados/notas.md) | Pendiente |
| 04 | [Editores básicos](04-editores-basicos/notas.md) | Pendiente |
| 05 | [Administración del sistema](05-administracion-del-sistema/notas.md) | Pendiente |
| 06 | [Procesos y alias](06-procesos-y-alias/notas.md) | Pendiente |
| 07 | [Scripting](07-scripting/notas.md) | Pendiente |
| 08 | [Lógica](08-logica/notas.md) | Pendiente |
| 09 | [Cron](09-cron/notas.md) | Pendiente |
| 10 | [Extras: Warp y Zsh](10-extras-warp-y-zsh/notas.md) | Pendiente |
<!-- FIN-INDICE (nuevo-tema.sh añade las filas encima de esta línea) -->

## Entorno

- Bash 5 (Homebrew): `/opt/homebrew/bin/bash`, el shell del sistema
- Terminal del curso: **Warp** (usa el shell del sistema: Bash)
- Terminal del día a día: iTerm2 con fish
- Configuración: `~/.bash_profile` y `~/.bashrc` (ver [tema 00](00-entorno/notas.md))
