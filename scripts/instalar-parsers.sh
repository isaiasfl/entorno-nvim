#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd "$(dirname "$0")" && pwd)
. "$SCRIPT_DIR/lib/versiones.sh"
export ENTORNO_PARSERS
PROJECT_ROOT=$(dirname "$SCRIPT_DIR")
XDG_ROOT=${NVIM_XDG_ROOT:-"$PROJECT_ROOT/.xdg/$ENTORNO_NVIM_VERSION"}

missing=
for parser in $ENTORNO_PARSERS; do
  [ -f "$XDG_ROOT/data/nvim/site/parser/$parser.so" ] || missing="$missing $parser"
done
if [ -z "$missing" ]; then
  printf '%s\n' "Parsers Tree-sitter ya instalados: $ENTORNO_PARSERS"
  exit 0
fi

# force: si un intento previo dejo las queries pero no el .so, nvim-treesitter
# lo da por instalado y nunca lo recompila. Solo se fuerzan los que faltan.
ENTORNO_PARSERS_FALTAN=$missing
export ENTORNO_PARSERS_FALTAN
"$SCRIPT_DIR/arrancar.sh" --headless \
  "+lua require('nvim-treesitter').install(vim.split(vim.env.ENTORNO_PARSERS_FALTAN, ' ', { trimempty = true }), { force = true }):wait(300000)" \
  "+qa"

# nvim sale con 0 aunque falle la compilacion: se comprueba el resultado para
# que el instalador muestre el error en vez de seguir como si nada.
missing=
for parser in $ENTORNO_PARSERS; do
  [ -f "$XDG_ROOT/data/nvim/site/parser/$parser.so" ] || missing="$missing $parser"
done
if [ -n "$missing" ]; then
  printf '%s\n' "Error: no se pudieron compilar los parsers Tree-sitter:$missing" >&2
  exit 1
fi
