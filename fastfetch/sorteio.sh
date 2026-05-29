#!/bin/bash
IMG_DIR="$HOME/.config/fastfetch/pngs"
LISTA="$HOME/.config/fastfetch/fila.txt"
USADAS="$HOME/.config/fastfetch/usadas.txt"

# Cria lista se não existir
if [ ! -f "$LISTA" ] || [ ! -s "$LISTA" ]; then
    ls "$IMG_DIR"/*.png 2>/dev/null | shuf > "$LISTA"
    > "$USADAS"
fi

# Pega primeira imagem da fila
IMAGEM=$(head -n 1 "$LISTA")

# Remove da fila
tail -n +2 "$LISTA" > "$LISTA.tmp"
mv "$LISTA.tmp" "$LISTA"

# Adiciona nas usadas
echo "$IMAGEM" >> "$USADAS"

# Se a fila ficou vazia, recria embaralhada sem a última usada
if [ ! -s "$LISTA" ]; then
    ls "$IMG_DIR"/*.png 2>/dev/null | shuf > "$LISTA"
    > "$USADAS"
fi

echo "$IMAGEM"
