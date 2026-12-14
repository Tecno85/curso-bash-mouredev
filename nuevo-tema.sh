#!/usr/bin/env bash
# Descripción: Crea la carpeta de un tema nuevo del curso a partir de la
#              plantilla y lo añade al índice del README.
# Uso:         ./nuevo-tema.sh "Nombre del tema"
# Ejemplo:     ./nuevo-tema.sh "Variables y tipos"  ->  01-variables-y-tipos/

set -euo pipefail

# 1. Comprobar que me pasaron el nombre del tema
if [ $# -eq 0 ]; then
    echo "Uso: $0 \"Nombre del tema\"" >&2
    exit 1
fi

titulo="$*"

# 2. Trabajar siempre desde la carpeta donde está este script
cd "$(dirname "$0")"

# 3. Convertir el título en nombre de carpeta:
#    quitar tildes -> minúsculas -> todo lo que no sea letra/número pasa a "-"
slug=$(printf '%s' "$titulo" \
    | sed 'y/áéíóúüñÁÉÍÓÚÜÑ/aeiouunAEIOUUN/' \
    | tr '[:upper:]' '[:lower:]' \
    | tr -cs 'a-z0-9' '-' \
    | sed 's/^-//; s/-$//')

# 4. Calcular el siguiente número (si el último es 03, este será 04)
ultimo=$(ls -d [0-9][0-9]-*/ 2>/dev/null | sort | tail -n 1 | cut -c1-2)
siguiente=$(printf '%02d' $((10#${ultimo:-0} + 1)))
carpeta="${siguiente}-${slug}"

# 5. Crear la carpeta con sus subcarpetas
mkdir -p "$carpeta/ejemplos" "$carpeta/ejercicios"

# 6. Copiar la plantilla de notas rellenando número, título y fecha
sed -e "s|{{NUMERO}}|$siguiente|" \
    -e "s|{{TITULO}}|$titulo|" \
    -e "s|{{FECHA}}|$(date +%Y-%m-%d)|" \
    plantillas/notas.md > "$carpeta/notas.md"

# 7. Añadir la fila al índice del README, justo encima de la marca FIN-INDICE
fila="| $siguiente | [$titulo]($carpeta/notas.md) | En curso |"
awk -v fila="$fila" '/<!-- FIN-INDICE/ { print fila } { print }' README.md > README.md.tmp
mv README.md.tmp README.md

echo "Tema creado: $carpeta/"
