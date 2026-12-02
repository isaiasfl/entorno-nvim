#!/bin/sh
# Cierra una sesion del entorno pidiendo antes a Neovim que salga de forma
# ordenada. Sin esto, kill-session lo mata y deja archivos swap huerfanos.
# Si hay cambios sin guardar, Neovim pregunta en su panel y la sesion sigue.
set -eu

[ "$#" -eq 1 ] || { printf '%s\n' 'Uso: tmux-cerrar-proyecto.sh SESION' >&2; exit 2; }
session=$1

t() {
  if [ -n "${ENTORNO_TMUX_SOCKET:-}" ] && [ -z "${TMUX:-}" ]; then
    command tmux -L "$ENTORNO_TMUX_SOCKET" "$@"
  else
    command tmux "$@"
  fi
}

aviso() {
  if [ -n "${TMUX:-}" ]; then
    t display-message -d 6000 "$1"
  else
    printf '%s\n' "$1" >&2
  fi
}

paneles_nvim() {
  t list-panes -s -t "=$session" -F '#{pane_id} #{pane_current_command}' 2>/dev/null |
    awk '$2 == "nvim" { print $1 }'
}

# Modo espera (lanzado en segundo plano): cuando el alumno responde y/n a la
# pregunta de Neovim, este sale y se cierra la sesion. Con C (cancelar) Neovim
# sigue abierto y, pasado un minuto, se deja de esperar sin cerrar nada.
if [ "${ENTORNO_CIERRE_ESPERA:-0}" = 1 ]; then
  intentos=0
  while [ -n "$(paneles_nvim)" ] && [ "$intentos" -lt 300 ]; do
    sleep 0.2
    intentos=$((intentos + 1))
  done
  [ -n "$(paneles_nvim)" ] || t kill-session -t "=$session" 2>/dev/null || true
  exit 0
fi

for pane in $(paneles_nvim); do
  t send-keys -t "$pane" Escape
  t send-keys -t "$pane" -l ':confirm qa'
  t send-keys -t "$pane" Enter
done

intentos=0
while [ -n "$(paneles_nvim)" ] && [ "$intentos" -lt 20 ]; do
  sleep 0.2
  intentos=$((intentos + 1))
done

pendiente=$(paneles_nvim | head -n 1)
if [ -n "$pendiente" ]; then
  aviso "Cambios sin guardar: responde en el editor y (guardar) o n (descartar) y el proyecto se cierra solo. C cancela."
  if [ -n "${TMUX:-}" ]; then
    # Desde el atajo: un codigo de error abre el modo copia de tmux y tapa la
    # pregunta de Neovim. Se enfoca el editor y se termina sin error.
    t select-window -t "$pendiente" 2>/dev/null || true
    t select-pane -t "$pendiente" 2>/dev/null || true
    ENTORNO_CIERRE_ESPERA=1 nohup "$0" "$session" >/dev/null 2>&1 &
    exit 0
  fi
  exit 1
fi
t kill-session -t "=$session"
