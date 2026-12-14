# Tema 00: Entorno (terminal, shell y configuración)

> Hecho el 2026-12-12, antes de empezar el curso. Actualizado el 2026-12-14.

## Referencias

- Vídeo (bloque "Configuración"):
  - [1 - Shell, Terminal y Bash](https://youtu.be/ABgLEKFhlZE?t=233)
  - [2 - Historia de Bash](https://youtu.be/ABgLEKFhlZE?t=844)
  - [3 - Bash en Windows](https://youtu.be/ABgLEKFhlZE?t=1224) (no me hace falta: uso macOS)
  - [4 - Warp](https://youtu.be/ABgLEKFhlZE?t=1630)
- Apuntes de MoureDev: [00_CONFIGURATION.md](https://github.com/mouredev/hello-bash-shell/blob/main/Course/00_CONFIGURATION.md)

## Terminal vs. shell

- **Terminal** (iTerm2, Warp, Terminal.app): la *ventana* donde escribo.
- **Shell** (bash, zsh, fish): el *programa* que interpreta lo que escribo.
- Una terminal puede ejecutar cualquier shell. Se configura en sus ajustes.

## Bash vs. fish

| | Bash | Fish |
|---|---|---|
| Para qué destaca | Scripts, servidores, DevOps | Comodidad al escribir |
| Dónde está | Casi en todas partes | Hay que instalarlo |
| Compatible POSIX | Sí | No |

- La sintaxis cambia: `nombre="Ivan"` (bash) vs `set nombre "Ivan"` (fish).
- Un script con `#!/usr/bin/env bash` siempre se ejecuta con Bash,
  lo lance desde el shell que lo lance.

## Versión de Bash en macOS

- macOS trae **Bash 3.2** (2007) en `/bin/bash`, por temas de licencia.
- Instalé **Bash 5** con `brew install bash` → `/opt/homebrew/bin/bash`.
- Comprobar: `echo $BASH_VERSION`. En fish sale vacío; ahí se usa `echo $FISH_VERSION`.

## Cómo quedó mi entorno

| Terminal | Shell | Para qué |
|---|---|---|
| Warp | Bash 5 (el shell del sistema) | El curso |
| iTerm2 | fish (elegido a mano en su perfil) | El día a día |

Pasos que hice:

1. Registrar Bash 5 como shell válido: `echo /opt/homebrew/bin/bash | sudo tee -a /etc/shells`.
   La `-a` de `tee` **añade** al final; sin ella se borraría el resto del archivo.
2. Cambiar el shell del sistema: `chsh -s /opt/homebrew/bin/bash`.
3. Warp en **Default**, para que use el shell del sistema. Si le pongo un shell personalizado,
   guarda la ruta con el número de versión (`Cellar/bash/5.3.20/...`) y deja de funcionar al actualizar Bash.
4. iTerm2: perfil Default → Command → Custom Shell → `/opt/homebrew/bin/fish`.

Para deshacerlo: `chsh -s /opt/homebrew/bin/fish`.

## Problema resuelto: "Broken pipe" al abrir Warp

- El mensaje `panicked ... Broken pipe` venía de **fnm**, el gestor de versiones de Node.
- Warp abre en la última carpeta usada. Si es un proyecto con `package.json`, fnm escribe
  "Using Node vXX" mientras Warp todavía prepara la terminal, y falla.
- Solución: `fnm env --use-on-cd --log-level quiet` en `~/.bashrc` (y en la config de fish).
- Lección: un *pipe roto* ocurre cuando un programa escribe y nadie está leyendo ya.

## Archivos de configuración

| Archivo | Cuándo se lee | Qué pongo ahí |
|---|---|---|
| `~/.bash_profile` | Al abrir una terminal (shell de inicio de sesión) | `PATH` y variables con `export` |
| `~/.bashrc` | En cada Bash interactivo | Alias, prompt, historial |

Mi `.bash_profile` hace `source ~/.bashrc`, así siempre se cargan los dos.

## Conceptos que aparecieron

- `PATH`: lista de carpetas, separadas por `:`, donde se buscan los programas.
  Si un programa no está en el PATH, aparece "command not found".
- `export VAR=valor`: crea una variable que heredan los programas hijos.
- `alias nombre='comando'`: atajo. Ej.: `alias ll='ls -lahG'`.
- `source archivo`: ejecuta el archivo en el shell actual (para recargar la config).
- `PS1`: variable que define cómo se ve el prompt.

## Resumen en 3 líneas

1. La terminal es la ventana; el shell es el intérprete.
2. Uso Bash 5 de Homebrew como shell del sistema; Warp lo usa y iTerm2 abre fish.
3. Entorno en `.bash_profile`; alias y prompt en `.bashrc`.
