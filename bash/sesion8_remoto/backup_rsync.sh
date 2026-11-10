#!/bin/bash

comprobar_conexion() {
    ssh -o BatchMode=yes servidor true 2>/dev/null
}

if [ -z "$1" ]; then
    echo "Uso: $0 <carpeta_remota>"
    exit 1
fi

CARPETA="$1"
FECHA=$(date +%F_%H-%M)
DESTINO="$HOME/backups/espejo"
LOG="$HOME/backups/backup.log"

mkdir -p "$DESTINO"

if ! comprobar_conexion; then
    echo "$FECHA - $CARPETA - ERROR: Servidor no disponible" >> "$LOG"
    exit 1
fi

if rsync -av "servidor:${CARPETA}/" "$DESTINO/"; then
    echo "$FECHA - $CARPETA - OK" >> "$LOG"
else
    echo "$FECHA - $CARPETA - ERROR" >> "$LOG"
    exit 1
fi