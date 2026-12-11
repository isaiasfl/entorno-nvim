# Changelog

## 1.3.8 — 2026-12-11

- `useState` (`us` + `Ctrl+j`): al escribir el nombre en el primer campo, el
  segundo se rellena solo (`data` → `setData`).
- Al completar una función de JavaScript/TypeScript se insertan los paréntesis
  con un hueco por parámetro y se muestra su firma con el parámetro actual
  subrayado; también al escribir `(` o `,`.
- Selector de temas (`Espacio u t`) renovado: ventana centrada con título y
  vista previa en vivo al moverse por la lista; Esc restaura el tema anterior
  y Enter guarda el elegido.
- Diecinueve temas más (28 en total, 40 con los claros): Dracula, Nord, Solarized Dark, Monokai Pro,
  Ayu Dark y Mirage, Material Deep Ocean, Nordic, Cyberdream, Flexoki y
  Oxocarbon, más las variantes Macchiato, Frappé, Storm, Moon, Dragon, Gruvbox
  Soft, Rosé Pine Moon y One Dark Darker. Todos fijados en `lazy-lock.json`.
- Doce temas claros: Catppuccin Latte, Tokyo Night Day, Kanagawa Lotus, Rosé
  Pine Dawn, Gruvbox Light, Everforest Light, Dayfox, One Light, VS Code
  Light, Solarized Light, Ayu Light y Flexoki Light (40 temas en total).
- Test tmux del selector de agentes: usa un `PATH` aislado, porque fallaba si
  `codex`, `opencode` o `pi` estaban instalados en `/usr/bin`.

## 1.3.7 — 2026-12-03

- Captura del panel de agentes renovada: ya no muestra la mascota antigua.

## 1.3.6 — 2026-12-03

- Autoguardado: al pasar a otro archivo (también desde el buscador o el árbol)
  o al cambiar de ventana se guarda el que se deja, si tiene cambios.
- Instalador del alumnado: en WSL avisa si la versión es anterior a 3.0.5 (con
  la IA se colaba texto raro en el editor) y explica cómo actualizar.
- Analizadores Tree-sitter: si la compilación falla, el instalador lo dice en
  vez de seguir como si nada.
- README: el comando de instalación va arriba del todo y las capturas de la
  bienvenida y del editor están renovadas.
- El zorro de la bienvenida sustituye al robot como logo en el README y en
  las guías (`IMG/zorro.png`).
- Test de temas al día: el selector tiene nueve temas desde que se quitó
  GitHub Dark.

## 1.3.5 — 2026-12-03

- tmux 3.4 (Debian 13): `entorno-dev` ya no aborta con
  `invalid option: extended-keys-format`; la opción se ignora si tmux no la
  conoce.
- Instalador del alumnado: si otro apt está en marcha (actualización
  automática de Ubuntu/WSL), espera hasta 5 minutos en vez de fallar.
- Analizadores Tree-sitter: repetir la instalación tras un fallo a medias los
  recompila; antes moría siempre en el mismo punto y había que borrar la
  carpeta.

## 1.3.4 — 2026-12-02

- `Ctrl-a Q` con cambios sin guardar: al responder `y` o `n` a la pregunta de
  Neovim, el proyecto se cierra solo (antes quedaba una terminal suelta y había
  que repetir el atajo). `C` cancela y se sigue trabajando.

## 1.3.3 — 2026-12-02

- Plegado con clic: columna `▾`/`▸` a la izquierda (también `za`, `zc`, `zo`);
  el bloque plegado muestra su primera línea con colores.
- La línea vertical del bloque donde está el cursor se resalta en naranja.
- Instalador: pantalla final corta (comprobación + cómo empezar), barra
  completa al terminar y sin la línea repetida de Ruff.
- Guía del alumno: plegado, cambiar etiquetas con `ciw` y `:EntornoInfo`.

## 1.3.2 — 2026-12-02

- Instalador compacto: barra al estilo pacman de Arch (la C avanza comiendo
  bolitas, una fase por tramo); el detalle queda en `instalacion.log` y, si
  algo falla, se muestran sus últimas líneas. `--detalle` lo enseña todo.
- El instalador del alumnado compila los analizadores Tree-sitter: sin ellos
  no se cerraban solas las etiquetas HTML (`<h3>`).
- `:EntornoInfo` comprueba todo (✓/✗) y dice si está al 100 %.
- Enter con el menú de completado abierto y sin sugerencia elegida hace salto
  de línea; antes aceptaba la sugerencia y se comía el `>` de `<h3>`.
- Logo nuevo (zorro e «if») en el instalador; lazygit y ortografía, opcionales.

## 1.3.1 — 2026-12-02

- Pantalla de inicio con el zorro y la «if» animados (piezas que caen); menos
  líneas (sin Buffers, perfil ni «Volver al inicio») para que el logo quepa.
- La tecla `c` del inicio abre un menú de configuración seguro.
- El entorno ya no usa nunca el Neovim del sistema en Linux: si falta el suyo
  (0.12.4) se para y pide repetir la instalación.
- El instalador termina con una **comprobación final real**: `[OK]`/`[FALTA]`
  por componente y aviso claro si algo no se instaló.
- `Ctrl-a Q` con cambios sin guardar enfoca el editor sin tapar la pregunta.

## 1.3.0 — 2026-11-28

- Nueva marca **IfuruCode**, con el símbolo de IFL · イフル en las guías y la
  mascota conservada; los comandos y rutas técnicas siguen siendo compatibles.
- Paneles: `Espacio a a` muestra u oculta el agente y `Espacio t t` la consola,
  conservando los procesos. Añadido un mapa visual y capturas actualizadas.
- Guía de Pi y Jarvis para el alumnado y asistente opcional de arranque limpio.
- ESLint, plantillas React Router y ejecución de archivos `.http` integrados.
- Selector visual ampliado a diez temas.

- Chuleta ampliada (`F1` → `c`): la copia descargada se renueva cada 7 días y,
  sin Internet, se abre la anterior. Se sustituye el antiguo aviso de revisión
  por su origen (PR #1, @dromerCode).

- Prettier 3.9.10 al guardar en JS, TS, JSX, TSX, HTML, CSS y JSON, el mismo
  formato que VS Code. Fijado en `tools/lsp-web` (lo instala `actualizar.sh`);
  respeta `.prettierrc`, `.editorconfig` y `.prettierignore`. Si falla o falta,
  formatea el LSP como antes. `Espacio uf` lo sigue desactivando y `Espacio lf`
  lo ejecuta a mano (PR #1, @dromerCode).

- `instalar-alumno.sh` instala también el **tree-sitter CLI** fijado (lo usa
  nvim-treesitter para compilar parsers y lo exige la comprobación del núcleo) y
  `--comprobar` avisa si falta. Detectado al preinstalar el entorno en las
  máquinas virtuales del alumnado.

## 1.2.2 — 2026-11-15

- README: sección **Vista rápida** con tres capturas propias del editor
  (bienvenida, árbol con TypeScript y panel de agentes), optimizadas a PNG de
  128 colores.

- `instalar-rapido.sh` pasa a llamarse **`install.sh`**, más corto y estándar;
  el comando de una línea se muestra en dos líneas para que no se corte al
  copiarlo. El README se reordena: alumnado (instalar, casos, uso, problemas) y
  después las fuentes, con citas de aviso y columnas de iconos alineadas.

- README: nueva tabla **Stack** al principio con las versiones reales del
  repositorio (Neovim, Node, pnpm, LSP, Ruff, Tree-sitter) y los sistemas
  soportados.

- README: «Qué es» recupera el logotipo IFL y explica el nombre: **IFL** se lee
  en japonés **イフル** (i-fu-ru), «Ifuru».

- README: índice con enlaces, cabecera con la mascota Ifuru y captura oficial
  de Windows Terminal (CC BY 4.0) en el manual de fuentes, con su procedencia
  documentada en `IMG/nerdfont/FUENTES.md`.

- README: la instalación se separa en **Linux** y **Windows 11 con WSL2**, con
  los pasos de WSL, el comando único y una sección propia de fuentes Nerd Font
  (Windows Terminal, VS Code y Linux) enlazada desde donde se necesita.

- Ruff deja de preguntarse: se instala con el resto del entorno, como Neovim o
  Node. Al alumnado el nombre no le dice nada y la pregunta solo añadía ruido;
  si la descarga falla, se avisa y Python sigue funcionando sin formato.

## 1.2.1 — 2026-11-15

- Instalación de una línea: la terminal nueva que se abre al terminar ya tiene
  `entorno-dev`. Antes heredaba la tubería de `curl`, bash arrancaba no
  interactivo, no leía `~/.bashrc` y el comando no aparecía.
- El aviso «Update available» de pnpm desaparece: `updateNotifier: false` en el
  `pnpm-workspace.yaml` de cada herramienta. La versión sigue fijada, así que el
  aviso solo confundía.

## 1.2.0 — 2026-11-15

- Ruff: Debian 13 y Ubuntu 26.04 no lo empaquetan, así que deja de pedirse al
  gestor del sistema. `scripts/instalar-ruff.sh` instala el binario oficial
  0.17.5 con SHA-256 en `.tools/`, sin `sudo`, `pip` ni cambios en el sistema;
  el instalador de alumnado lo ofrece una vez y el arranque lo añade al PATH.
  El LSP exige 0.5.3 o posterior: una versión antigua avisa en `:EntornoInfo` en
  lugar de arrancar un servidor roto. Documentado `ruff_lsp` como obsoleto.

- Python: Ruff formatea al guardar como programa (`ruff format`), no como
  servidor LSP, para no duplicar avisos con Pyright. Pyright pasa a diagnósticos
  push: antes, al abrir un archivo, a veces no mostraba nada hasta escribir.

- `vim.highlight` estaba deprecado en Neovim 0.12 y mostraba un aviso en cada
  yank; ahora usa `vim.hl.on_yank`, sin avisos en `:checkhealth`.

- tmux: los avisos PREFIJO/COPIA/ZOOM vuelven a mostrarse como etiquetas. Las
  comas de sus estilos partían la condición `#{?}` y dejaban texto suelto en la
  barra inferior.

- Instalador de una línea (`install.sh`): descarga o actualiza el
  repositorio y delega en el instalador de alumnado, leyendo las preguntas de
  `/dev/tty` para que funcione al ejecutarse como `curl | bash`.

- Las preguntas de los instaladores van enmarcadas con líneas y en tres líneas
  de texto: qué se pregunta, qué escribir y qué ocurre si no se escribe nada.

- El instalador abre con la cabeza de Ifuru y la firma `by IFL ·
  entorno-nvim`, igual que la bienvenida; antes mostraba las letras IFL.

- La instalación de una línea se destaca al inicio de la sección de alumnado
  del README, con el paso a paso como alternativa.

- `CONTEXTO_INICIAL.md` se mueve a `docs/historia/contexto-inicial.md` con una
  nota de documento histórico, y `AGENTS.md` queda marcado como documentación
  interna de desarrollo. Ninguno lo lee el entorno ni hace falta para usarlo.

- La bienvenida muestra la versión del entorno junto a «Neovim de Isaías»,
  leída de `VERSION`, para identificar la copia en uso.

- Iconos: `:EntornoIconos` activa, desactiva y guarda la elección en
  `.xdg/iconos`, y la aplica sin reiniciar el editor. El árbol de archivos, la
  barra inferior y la bienvenida comparten ahora el mismo interruptor, de modo
  que sin Nerd Font no quedan cuadros ni huecos. El instalador de alumnado avisa
  dónde se instala la fuente en Windows/WSL2 y en Linux; nadie cambia de modo
  por su cuenta y el defecto sigue siendo el de antes.

- Bienvenida: la cabeza de Ifuru en bloques Unicode sustituye a las letras IFL;
  el logo se muestra desde 28 filas.

- git-delta como mejora opcional de lazygit: integración local para Neovim/tmux,
  aviso de requisito y oferta en instaladores sin bloquear si falta.

- Markdown largo: la ventana docs sitúa la lectura al principio, usando el modo
  de desplazamiento de tmux y sin paginador externo.
- TypeScript/TSX: el formateador LSP ya instalado inserta los puntos y coma
  sintácticos al guardar, además de ajustar la sangría. Espacio uf lo desactiva.

- Lectura Markdown con mdcat: Espacio m r abre el archivo guardado en una ventana
  tmux docs reutilizable; Espacio m d permite elegir documentación del proyecto.
  r recarga y q cierra y devuelve el foco al editor. Disponible en todos los
  perfiles, sin paginador ni instalación automática; no altera el flujo PDF.

- `entorno-dev .` respeta la carpeta actual aunque sea una subcarpeta de un
  repositorio Git. Antes subía a su raíz y podía reutilizar la sesión de otro
  ejercicio. Las rutas explícitas tienen sesión propia; el selector conserva
  la búsqueda de repositorios. Documentado el alias que transmite argumentos.
- Validación HTML local con html-validate 11.16.2: atributos mal escritos,
  ids repetidos, etiquetas desconocidas y cierres incorrectos. Diagnósticos
  automáticos incluso sin guardar, visibles con `gl`, sin analizar estilo ni
  exigir documento completo a un fragmento. Incluida en el instalador web.
- Emmet en HTML/CSS con `Ctrl+j`, compartido con las plantillas existentes.
  `clg` en JS/TS y `!` en HTML conservan su expansión. Plugin fijado por commit,
  sin Node ni servidor adicional. Tab mantiene su comportamiento.
- **Perfil único del alumnado**: `instalar-alumno.sh` instala web, Bash,
  Python y Docker sin preguntar. `--perfil dwec`/`si` se aceptan y equivalen.
- Menú de `Espacio` reorganizado al estilo LazyVim: `b` archivos abiertos,
  `t` texto y edición (con la tecla nativa entre paréntesis), `r` ejecutar
  el archivo (Bash, Python, JS, TS) en la terminal de abajo. `Esc` limpia la
  búsqueda; salen del menú `Espacio d`, `h` y `q` (ahora `Espacio t d`).
- WSL: el pegado desde el portapapeles de Windows ya no deja `^M` (se quitan
  los `\r`, receta de `:help clipboard-wsl`).
- Comentar como en VS Code con `Ctrl+/` (línea o selección); `Espacio t c`
  también en modo visual. El menú ajusta su ancho y no corta descripciones.
- Avisos cortos para que Neovim no pida ENTER y no se coma teclas.

- Reinstalar tras mover o borrar la carpeta del repositorio ya no falla:
  el comando `entorno-dev` roto se redirige a la copia actual con un aviso.
  Si apunta a otra copia existente, se pregunta antes de cambiarlo.
- Si el comando `entorno-dev` no se puede actualizar, la instalación termina
  con un aviso y la alternativa `./bin/entorno-dev`, no con un error genérico.
- `instalar-alumno.sh` sin opciones muestra un menú (1 = DWEC, 2 = SI),
  recuerda la elección y la propone con Enter al actualizar. `entorno-dev`
  usa ese perfil por defecto.
- El instalador de alumno pregunta antes de instalar paquetes del sistema que
  falten, sin necesidad de `--sistema`; `--sin-sistema` lo impide.
- Mensajes más claros ante opciones erróneas, ejecución como root o falta de
  paquetes, con el comando exacto para continuar.
- `scripts/actualizar.sh`: corrige finales CRLF, restaura `lazy-lock.json`,
  ofrece cerrar sesiones antiguas, hace `git pull --ff-only` y reinstala con
  el perfil recordado.
- Ortografía en español e inglés (`spelllang=es,en`) en Markdown, texto y
  commits; diccionario de Neovim verificado por SHA-256, sin hunspell.
  Faltas en rojo (visibles en WSL y tmux) y menú `Espacio o` (corregir,
  siguiente, añadir, activar).
- Docker: errores y completado en Dockerfile y `compose.yaml` en todos los
  perfiles (servidores fijados en `tools/lsp-docker`).
- Formato automático al guardar (TS, JS, HTML, CSS, JSON, Docker; Bash con
  shfmt y Python con ruff si están instalados). `Espacio uf` lo alterna.
- Mensajes de TypeScript/JavaScript en español.
- Snippets para Bash (20), Python (19), Dockerfile (9), Compose (10) y CSS (9).
- `Espacio s`: lista de plantillas del lenguaje con buscador, sin recordar prefijos.
- Menú `Espacio l`: definición, documentación, usos, renombrar y arreglos.
- Aviso visible al abrir un archivo cuyo servidor no está instalado.
- El instalador SI ofrece `shfmt` y `ruff` como recomendados opcionales.
- `Ctrl-a Q` y `actualizar.sh` cierran Neovim de forma ordenada antes de
  cerrar la sesión (preguntan si hay cambios sin guardar). Los swap de un
  Neovim que ya no existe se resuelven sin la pantalla «Found a swap file»:
  se borran si no hay cambios o se recuperan con un aviso en español.
- Errores visibles en WSL y tmux: letra E/W en el margen, subrayado simple de
  color y mensaje al final de la línea del cursor. La barra de estado dice
  «Errores: 4  Avisos: 1» en lugar de `E:4 W:1`.
- `Espacio e` abre el explorador al instante; `Espacio E` localiza el archivo
  actual (sustituyen a `Espacio e e` y `Espacio e f`).
- Neovim avisa si falta ShellCheck al abrir Bash: sin él no hay diagnósticos.
- El instalador de alumno avisa si el repositorio está en `/mnt/c` en WSL2.
- `.gitattributes` fuerza finales de línea LF aunque Git use `core.autocrlf`,
  evitando `^M` en Neovim y archivos marcados como modificados en WSL2.

## 1.1.0 — 2026-09-27

- Ayuda de teclas con Espacio ? y F1, movimientos, edición, errores y snippets.
- Snippets propios para HTML, JavaScript, TypeScript y componentes/hooks React.
- JSDoc generado mediante TypeScript al escribir /** y Enter o Espacio lj.
- Completado nativo solicitado al escribir letras de nombres de variables.
- Líneas ajustadas al ancho, diagnósticos legibles en ventanas y hover delimitado.
- Guías de indentación de colores con plugin fijado; pliegues nativos.
- Instaladores con plan previo, Enter para iniciar, --yes para automatización,
  fases, colores, resumen de resultados y aviso explícito de fallo.
- README con rutas de instalación, diagrama Mermaid, opciones, actualización
  y activación opcional del comando nvim.

### Mejoras docentes incluidas desde la 1.0.0

- El instalador esencial admite `--perfil dwec` e instala únicamente Node,
  Neovim, plugins y servidores web, sin herramientas de PDF ni fixtures de
  prueba.
- Las terminales de las sesiones reciben el Node local verificado, por lo que
  `node`, `npm`, `npx` y Corepack funcionan sin modificar la shell del alumno.
- Los perfiles web exponen también el compilador `tsc` fijado por el entorno;
  los proyectos pueden seguir declarando su propia versión de TypeScript.
- Las instalaciones mínimas de Debian comprueban `xz-utils` y los certificados
  TLS antes de descargar Node, evitando un fallo que podía quedar oculto en
  sistemas WSL más completos.
- En Debian y Ubuntu, el modo `--sistema` comprueba `apt-get`, `sudo` y los
  certificados después de instalar, y explica cuándo debe intervenir el
  profesor o administrador.

Todos los cambios relevantes de este proyecto se documentan aquí.

### Evolución portable — 2026-09-13

- primera fase del entorno docente portable: perfiles inicial, DWEC, SI y
  profesor, con IA desactivada salvo opcion expresa;
- entrada sin tmux y sesiones optativas, con dos paneles sin IA y tres con IA;
- arranque nativo sin descargas ni bloqueo por servidores o plugins ausentes;
- herramientas privadas nuevas bajo `.tools/`, sin enlace global automatico;
- estado por perfil, runtime Wayland conservado y rutas personales recuperadas
  para lazygit y visores;
- correccion de `NVIM_BIN` en tmux para que conserve el wrapper aislado;
- pruebas de perfiles y navegacion nativa; regresion tmux adaptada a 3.7;
- Omarchy: pruebas locales de esta fase; WSL2/Debian y el entorno completo de
  lenguajes siguen pendientes de validacion en esta revision.

Los scripts de activacion/restauracion V1 se conservan, pero no son parte de
la via portable. No se actualizan dependencias ni se instalan herramientas
globales en esta fase.

## [1.0.0] - 2026-08-10

### Incluye

- configuración modular de Neovim 0.12.4 con dashboard nativo;
- búsqueda, exploración, edición, Git y Tree-sitter fijados;
- LSP y completado nativos para Lua, web y Python;
- sesiones tmux aisladas por proyecto y transporte seguro hacia agentes CLI;
- exportación Markdown a PDF A4 mediante Pandoc, CSS y Chromium;
- instalación, comprobación, activación y restauración reproducibles.

### Limitaciones conocidas

- solo Debian 13 x86_64 está probado;
- Arch/CachyOS y macOS siguen como objetivos sin validación real;
- BashLS está aplazado;
- Markdown/PDF presupone documentos propios y confiables;
- no se instala ni configura ningún proveedor de agentes.

El tag anotado `v1.0.0` queda pendiente de aprobación expresa y no forma parte
de esta preparación.
