#!/bin/sh
entorno_color_reset= entorno_color_ok= entorno_color_aviso= entorno_color_error=
if [ -t 1 ] && [ "${TERM:-dumb}" != dumb ] && [ -z "${NO_COLOR:-}" ]; then
  entorno_color_reset=$(printf '\033[0m')
  entorno_color_ok=$(printf '\033[32m')
  entorno_color_aviso=$(printf '\033[33m')
  entorno_color_error=$(printf '\033[31m')
fi
entorno_version_repo() {
  sed -n '1p' "$PROJECT_ROOT/VERSION"
}
entorno_banner() {
  if [ -t 1 ] && [ "${TERM:-dumb}" != dumb ]; then
    printf '\033[2J\033[H'
  fi
  # Mismo logo que nvim/lua/config/logo.lua (zorro + «if»), generado desde sus
  # cuadriculas: con color verdadero si la terminal lo admite, en bloques si no.
  if [ -n "$entorno_color_reset" ]; then
    printf '%s\n' "$(printf '  \033[0m \033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[49m▄\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[38;2;243;154;31m\033[49m▄\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[0m \033[0m      \033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[0m \033[0m \033[0m \033[0m \033[38;2;230;230;230m\033[49m▄\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m')"
    printf '%s\n' "$(printf '  \033[0m \033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[49m▄\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[38;2;243;154;31m\033[49m▄\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[0m \033[0m      \033[38;2;243;154;31m\033[49m▀\033[38;2;243;154;31m\033[49m▀\033[38;2;243;154;31m\033[49m▀\033[0m \033[0m \033[0m \033[0m \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m')"
    printf '%s\n' "$(printf '  \033[0m \033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;244;235;221m\033[48;2;243;154;31m▀\033[38;2;244;235;221m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;244;235;221m\033[48;2;243;154;31m▀\033[38;2;244;235;221m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[0m \033[0m      \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m')"
    printf '%s\n' "$(printf '  \033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;30;36;51m▀\033[38;2;243;154;31m\033[48;2;30;36;51m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;30;36;51m▀\033[38;2;243;154;31m\033[48;2;30;36;51m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[0m      \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m')"
    printf '%s\n' "$(printf '  \033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;30;36;51m\033[48;2;30;36;51m▀\033[38;2;30;36;51m\033[48;2;30;36;51m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;30;36;51m\033[48;2;30;36;51m▀\033[38;2;30;36;51m\033[48;2;30;36;51m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;244;235;221m▀\033[38;2;243;154;31m\033[48;2;243;154;31m▀\033[0m      \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m')"
    printf '%s\n' "$(printf '  \033[0m \033[38;2;244;235;221m\033[49m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;30;36;51m▀\033[38;2;244;235;221m\033[48;2;30;36;51m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[49m▀\033[0m \033[0m      \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m')"
    printf '%s\n' "$(printf '  \033[0m \033[0m \033[0m \033[38;2;244;235;221m\033[49m▀\033[38;2;244;235;221m\033[49m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[49m▀\033[38;2;244;235;221m\033[49m▀\033[0m \033[0m \033[0m \033[0m      \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m')"
    printf '%s\n' "$(printf '  \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[38;2;244;235;221m\033[49m▀\033[38;2;244;235;221m\033[49m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[48;2;244;235;221m▀\033[38;2;244;235;221m\033[49m▀\033[38;2;244;235;221m\033[49m▀\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m \033[0m      \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[38;2;230;230;230m\033[48;2;230;230;230m▀\033[0m \033[0m \033[0m \033[0m \033[0m \033[0m')"
  else
    cat <<'IFURU'
   █▄              ▄█       ███    ▄██████ 
   ███▄          ▄███       ▀▀▀    ███     
   ██████████████████       ███  ████████  
  ████████████████████      ███    ███     
  ████████████████████      ███    ███     
   ▀████████████████▀       ███    ███     
     ▀▀██████████▀▀         ███    ███     
         ▀▀██▀▀             ███    ███     
IFURU
  fi
  printf '\n%s\n' '              IfuruCode'
  printf '%s\n' "$entorno_color_reset"
  printf 'by IFL · IfuruCode v%s | %s\n' "$(entorno_version_repo)" "$1"
  printf '%s\n\n' 'Neovim · Node · LSP · tmux · búsqueda · Git'
}
entorno_confirmar_inicio() {
  printf '\n%s\n' 'ELIJA LA FORMA DE INSTALAR'
  printf '%s\n' '  SIN --sistema: instala componentes locales en el repositorio.'
  printf '%s\n' '  CON --sistema: ademas ofrece instalar los paquetes del sistema que falten.'
  printf '%s\n' '    Ejemplos: Git, tmux, fzf, fd/fdfind, ripgrep, Lazygit, curl,' '    unzip, compilador y navegador para PDF; tambien ofrece opcionales' '    como Pandoc y Poppler si faltan y el gestor los admite.'
  printf '%s\n' '    Comando: ./scripts/instalar.sh --sistema'
  printf '%s\n' '  --sistema muestra el comando del gestor y pide permiso antes de sudo.'
  printf '%s\n' '  Neovim, Node, plugins y LSP se preparan localmente en ambos modos.'
  printf '\n%s\n' 'ANTES DE COMENZAR'
  printf '  Modalidad: %s\n' "$1"
  printf '%s\n' '  - Comprobara requisitos y reutilizara lo ya instalado.' '  - Descargara los componentes locales que falten dentro del repositorio.' '  - Preparara plugins y servidores de lenguaje de la modalidad elegida.'
  if [ "$sistema_auto" -eq 1 ]; then
    printf '%s\n' '  - Si faltan paquetes del sistema, mostrara el comando y pedira permiso para sudo.'
  else
    printf '%s\n' '  - MODO LOCAL: no instalara paquetes del sistema ni ejecutara sudo.'
    printf '%s\n' '  - Si falta un requisito imprescindible del sistema, se detendra.'
    printf '%s\n' '  Para ofrecer tambien la instalacion de esos paquetes, cancele y use:'
    printf '%s\n' '    ./scripts/instalar.sh --sistema'
  fi
  printf '%s\n' '  - No sustituira su configuracion habitual ni el comando nvim.'
  printf '%s\n' '  - Preparara el entorno completo, incluidos parsers y requisitos para Markdown/PDF.'
  if [ "$inicio_sin_pausa" -eq 1 ]; then
    printf '\n%s\n' '[INFO] Inicio sin pausa solicitado con --yes.'
    return 0
  fi
  if [ ! -t 0 ]; then
    printf '%s\n' 'No hay entrada interactiva. Use --yes si desea iniciar sin pausa.' >&2
    return 1
  fi
  entorno_preguntar 'Pulsa Enter para empezar' \
    'Ctrl+C cancela sin tocar nada. Enter no autoriza sudo.'
  IFS= read -r inicio_respuesta || return 1
  if [ -n "$inicio_respuesta" ]; then
    printf '%s\n' 'Cancelado: solo Enter confirma el inicio.'
    exit 0
  fi
}
# Marco destacado. El alumnado no lee parrafos: el marco separa la accion del
# resto del registro. Uso: entorno_marco "Titulo" "linea" "linea"
entorno_marco() {
  entorno_marco_titulo=$1
  shift
  printf '\n%s\n' '------------------------------------------------------------'
  printf '%s%s%s\n' "$entorno_color_aviso" "$entorno_marco_titulo" "$entorno_color_reset"
  for entorno_marco_linea in "$@"; do
    printf '  %s\n' "$entorno_marco_linea"
  done
  printf '%s\n' '------------------------------------------------------------'
}

# Igual que el marco, y ademas deja el cursor esperando la respuesta.
entorno_preguntar() {
  entorno_marco "$@"
  printf '> '
}

# Progreso compacto: el detalle de cada fase va a un registro y en pantalla un
# comecocos naranja (el color del zorro) se come una bolita por fase terminada.
# Se desactiva con ENTORNO_DETALLE=1 o si la salida no es una terminal.
entorno_progreso_activo=0
entorno_progreso_pid=
entorno_progreso_actual=
entorno_progreso_iniciar() {
  [ "${ENTORNO_DETALLE:-0}" != 1 ] && [ -t 1 ] || return 0
  entorno_progreso_log=$1
  entorno_progreso_total=$2
  entorno_progreso_hechas=0
  : >>"$entorno_progreso_log" 2>/dev/null || return 0
  printf '\n  Instalando (el detalle queda en %s)\n\n' "$entorno_progreso_log"
  exec 3>&1 4>&2 >>"$entorno_progreso_log" 2>&1
  entorno_progreso_activo=1
}
entorno_progreso_cerrar() {
  if [ -n "$entorno_progreso_pid" ]; then
    kill "$entorno_progreso_pid" 2>/dev/null || true
    wait "$entorno_progreso_pid" 2>/dev/null || true
    entorno_progreso_pid=
  fi
  [ -n "$entorno_progreso_actual" ] || return 0
  if [ "$1" = ok ]; then
    printf '\r\033[K  %s✓%s %s\n' "$entorno_color_ok" "$entorno_color_reset" "$entorno_progreso_actual" >&3
    entorno_progreso_hechas=$((entorno_progreso_hechas + 1))
  else
    printf '\r\033[K  %s✗ %s%s\n' "$entorno_color_error" "$entorno_progreso_actual" "$entorno_color_reset" >&3
  fi
  entorno_progreso_actual=
}
entorno_progreso_fase() {
  entorno_progreso_cerrar ok
  entorno_progreso_actual=$1
  printf '\n[EN CURSO] %s\n' "$1"
  naranja=
  [ -z "$entorno_color_reset" ] || naranja=$(printf '\033[38;5;214m')
  # Barra al estilo de pacman en Arch (ILoveCandy): la C avanza por la barra,
  # deja «-» detras y se come las «o». Cada fase recorre su tramo despacio y,
  # si tarda mas, se queda masticando al final del tramo.
  ancho=44
  desde=$((entorno_progreso_hechas * ancho / entorno_progreso_total))
  hasta=$(((entorno_progreso_hechas + 1) * ancho / entorno_progreso_total - 1))
  [ "$hasta" -ge "$desde" ] || hasta=$desde
  contador="$((entorno_progreso_hechas + 1))/$entorno_progreso_total"
  (
    trap - 0
    paso=0
    pos=$desde
    while :; do
      if [ $((paso % 2)) -eq 0 ]; then boca=C; else boca=c; fi
      barra=
      col=0
      while [ "$col" -lt "$ancho" ]; do
        if [ "$col" -lt "$pos" ]; then barra="$barra-"
        elif [ "$col" -eq "$pos" ]; then barra="$barra$naranja$boca$entorno_color_reset"
        elif [ $((col % 3)) -eq 0 ]; then barra="${barra}o"
        else barra="$barra "
        fi
        col=$((col + 1))
      done
      printf '\r\033[K  [%s] %5s  %s' "$barra" "$contador" "$1" >&3
      paso=$((paso + 1))
      [ $((paso % 3)) -ne 0 ] || [ "$pos" -ge "$hasta" ] || pos=$((pos + 1))
      sleep 0.15
    done
  ) &
  entorno_progreso_pid=$!
}
# Uso: entorno_progreso_terminar CODIGO. Si fallo, muestra el final del registro.
entorno_progreso_terminar() {
  [ "$entorno_progreso_activo" = 1 ] || return 0
  if [ "$1" -eq 0 ]; then
    entorno_progreso_cerrar ok
    # Barra completa al terminar, en vez de desaparecer.
    naranja=
    [ -z "$entorno_color_reset" ] || naranja=$(printf '\033[38;5;214m')
    printf '  [%s%s%s] %5s  listo\n' "$(printf '%043d' 0 | tr 0 -)" "$naranja" "C$entorno_color_reset" \
      "$entorno_progreso_total/$entorno_progreso_total" >&3
  else
    entorno_progreso_cerrar fallo
  fi
  exec 1>&3 2>&4 3>&- 4>&-
  entorno_progreso_activo=0
  if [ "$1" -ne 0 ]; then
    printf '\n%s\n' '  Ultimas lineas del registro:'
    tail -n 20 "$entorno_progreso_log" | sed 's/^/    /'
    printf '  Registro completo: %s\n' "$entorno_progreso_log"
  fi
}

entorno_fase() {
  entorno_fase_actual=$1
  if [ "$entorno_progreso_activo" = 1 ]; then
    entorno_progreso_fase "$1"
    return 0
  fi
  printf '\n%s[EN CURSO] %s%s\n' "$entorno_color_aviso" "$entorno_fase_actual" "$entorno_color_reset"
}
entorno_instalacion_salida() {
  entorno_salida_codigo=$?
  trap - 0
  entorno_progreso_terminar "$entorno_salida_codigo"
  if [ "$entorno_salida_codigo" -ne 0 ]; then
    printf '\n%s[ERROR] INSTALACION O COMPROBACION INCOMPLETA (codigo %s)%s\n' "$entorno_color_error" "$entorno_salida_codigo" "$entorno_color_reset" >&2
    printf 'Fase que no termino: %s\n' "${entorno_fase_actual:-inicio}" >&2
    printf '%s\n' 'Revise el error o los requisitos pendientes indicados justo arriba.' 'No se confirma que todo este instalado. Resuelva el aviso y repita el comando.' >&2
  fi
  exit "$entorno_salida_codigo"
}
# Se llama solo despues de completar las fases y comprobaciones del instalador.
entorno_resumen_instalacion() {
  resumen_perfil=$1
  resumen_tipo=$2
  printf '\n%s\n' '================================================================'
  if [ "${entorno_checks_fallidos:-0}" -gt 0 ]; then
    printf '%s[AVISO] INSTALACION INCOMPLETA: revise la lista COMPROBACION FINAL%s\n' "$entorno_color_error" "$entorno_color_reset"
  elif [ -n "${faltan_opcionales:-}" ] && [ "$resumen_tipo" = completa ]; then
    printf '%s[AVISO] PREPARADA CON OPCIONALES PENDIENTES%s\n' "$entorno_color_aviso" "$entorno_color_reset"
  else
    printf '%s[OK] INSTALACION PREPARADA%s\n' "$entorno_color_ok" "$entorno_color_reset"
  fi
  printf '%s\n' '================================================================'
  printf '  Version del entorno: %s\n' "$(entorno_version_repo)"
  printf '  Perfil: %s | Modalidad: %s\n' "$resumen_perfil" "$resumen_tipo"
  printf '  Repositorio: %s\n\n' "$PROJECT_ROOT"
  # El alumnado ya ve la lista real COMPROBACION FINAL justo encima.
  if [ "$resumen_tipo" != alumnado ]; then
    printf '%s\n' '  [##########] Neovim y Node: fases completadas'
    printf '%s\n' '  [##########] Plugins: revisiones del lockfile preparadas'
    printf '%s\n' '  [##########] Servidores de lenguaje: fase completada'
  fi
  if [ "${entorno_ortografia_ok:-1}" -eq 1 ]; then
    printf '%s\n' '  [##########] Ortografía: español e inglés'
  else
    printf '%s[AVISO] Ortografía solo en inglés: no se pudo descargar el diccionario español%s\n' "$entorno_color_aviso" "$entorno_color_reset"
  fi
  if [ "$resumen_tipo" = completa ]; then
    printf '%s\n' '  [##########] Tree-sitter: herramientas y parsers preparados'
    if [ -n "${faltan_opcionales:-}" ]; then
      printf '%s\n' '  [AVISO] Hay herramientas opcionales pendientes:'
      imprimir_lista "$faltan_opcionales"
      printf '%s\n' '          Consulte los avisos anteriores para PDF y otras funciones.'
    else
      printf '%s\n' '  [OK] No faltan paquetes opcionales detectados en la comprobación inicial'
    fi
  else
    printf '%s\n' '  [##########] Arranque aislado de Neovim comprobado'
    if [ "${entorno_lanzador_ok:-1}" -eq 1 ]; then
      printf '%s\n' '  [OK] Lanzador entorno-dev preparado en ~/.local/bin'
    else
      printf '%s[AVISO] Comando entorno-dev sin actualizar: vea el aviso anterior%s\n' "$entorno_color_aviso" "$entorno_color_reset"
    fi
    printf '%s\n' '  [INFO] Este perfil no instala las herramientas de Markdown/PDF'
  fi
  if [ "$resumen_tipo" = alumnado ]; then
    printf '\n'
    printf '%s\n' '  EMPIECE AQUI:' '    cd /ruta/a/mi-proyecto' '    entorno-dev .'
    printf '%s\n' '  Si la terminal no encuentra entorno-dev, desde esta carpeta:' '    ./bin/entorno-dev /ruta/a/mi-proyecto'
  else
    printf '\n%s\n' '  EMPIECE AQUI (desde la carpeta del repositorio):'
    printf '    ./bin/entorno-dev --perfil %s --sin-ia /ruta/a/mi-proyecto\n' "$resumen_perfil"
  fi
  printf '\n'; printf '%s\n' '  SOLO EL EDITOR:' '    ./scripts/arrancar.sh /ruta/a/archivo'
  printf '\n'; printf '%s\n' '  DENTRO DE NEOVIM:' '    Esc y Espacio ?   Ayuda de teclas' '    Espacio e        Explorador' '    Espacio w        Guardar' '    :bd              Cerrar archivo sin salir'
  printf '\n%s\n' '  COMANDOS EN EL PATH:'
  if [ "${entorno_lanzador_ok:-1}" -eq 0 ]; then
    printf '%s\n' '    [AVISO] entorno-dev no se ha actualizado; use ./bin/entorno-dev.'
  elif [ "$resumen_tipo" = completa ]; then
    printf '%s\n' '    Lanzador entorno-dev preparado en ~/.local/bin.'
  fi
  case ":$PATH:" in
    *":$HOME/.local/bin:"*) printf '%s\n' '    Puede usar entorno-dev desde cualquier carpeta.' ;;
    *) printf '%s\n' '    Falta ~/.local/bin en el PATH de esta terminal.' '    Bash/Zsh: export PATH="$HOME/.local/bin:$PATH"' '    Fish: fish_add_path "$HOME/.local/bin"' '    Para Bash/Zsh, conserve la linea en ~/.bashrc o ~/.zshrc.' ;;
  esac
  printf '%s\n' '    nvim no se sustituye automaticamente.'  '    Activacion opcional de nvim y su configuracion: README.md.'
  if [ "$resumen_tipo" = alumnado ]; then
    printf '\n%s\n' '  ACTUALIZAR: ./scripts/actualizar.sh'
  else
    printf '\n%s\n' '  ACTUALIZAR: ./scripts/actualizar.sh --completo'
  fi
  printf '%s\n' '  Lazygit utiliza la version del sistema; no se actualiza aqui.'
  printf '%s\n' '  La IA es opcional: no se instalan clientes ni credenciales.'
  printf '%s\n' '  Documentacion: README.md y docs/alumno.md'
  printf '%s\n\n' '================================================================'
}
