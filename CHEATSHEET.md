# Chuleta de Bash

Resumen rápido para consultar. Crece con cada tema del curso.

## Información del entorno

| Comando | Qué hace |
|---|---|
| `echo $0` | Muestra el shell en el que estoy |
| `echo $BASH_VERSION` | Versión de Bash |
| `echo $PATH` | Carpetas donde se buscan los programas |
| `command -v claude` | Dice dónde está un programa (o nada si no existe) |

## Navegación

| Comando | Qué hace |
|---|---|
| `pwd` | Carpeta actual |
| `ls -la` | Lista archivos, incluidos los ocultos |
| `cd carpeta` / `cd ..` / `cd ~` / `cd -` | Entrar / subir / ir a casa / volver a la anterior |

## Ejecutar scripts

```bash
chmod +x script.sh   # Darle permiso de ejecución (solo una vez)
./script.sh          # Ejecutarlo
bash script.sh       # Ejecutarlo sin necesidad de permiso
```

## Configuración

```bash
export VAR="valor"   # Variable de entorno (la heredan los programas que lances)
alias atajo='cmd'    # Atajo de comando
source ~/.bashrc     # Recargar la configuración sin cerrar la terminal
```

## Variables

## Condicionales

## Bucles

## Funciones
