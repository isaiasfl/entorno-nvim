#!/bin/sh
# Copia nevi/*.toml a ~/.config/nevi poniendo la ruta real del repositorio.
# Si ya hay un fichero distinto, antes guarda una copia con fecha al lado.
set -eu

repo=$(CDPATH= cd "$(dirname "$0")/.." && pwd -P)
destino=$HOME/.config/nevi
marca=$(date +%Y%m%d-%H%M%S)
escapado=$(printf '%s' "$repo" | sed 's/[\\&|]/\\&/g')

case $repo in
  *\"* | *\\*) printf '%s\n' "Error: la ruta del repositorio no puede llevar comillas ni barras invertidas" >&2; exit 1 ;;
esac

mkdir -p "$destino"
for nombre in config.toml languages.toml; do
  nuevo=$destino/$nombre.nuevo
  sed "s|__REPO__|$escapado|g" "$repo/nevi/$nombre" >"$nuevo"
  if [ -f "$destino/$nombre" ] && ! cmp -s "$nuevo" "$destino/$nombre"; then
    cp -p "$destino/$nombre" "$destino/$nombre.copia-$marca"
    printf 'Copia guardada: %s\n' "$destino/$nombre.copia-$marca"
  fi
  mv "$nuevo" "$destino/$nombre"
  printf 'Desplegado: %s\n' "$destino/$nombre"
done
