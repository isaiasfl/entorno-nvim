<img src="../IMG/zorro.png" alt="Logo de IfuruCode: zorro e if en pixel art" width="200">

**IfuruCode · IFL · イフル**

# Guía del alumno

> **Para la primera clase usa la instalación esencial.** El instalador completo
> se conserva para prácticas posteriores que necesiten LSP web, parsers o PDF.

## Instalación esencial recomendada (Ubuntu, Pop!_OS y WSL2)

El mismo instalador detecta Linux x86_64 y ARM64 (`aarch64` o `arm64`),
incluido WSL2 en Windows con Snapdragon. Selecciona Neovim y Node nativos
y verifica sus SHA-256. Los paquetes del sistema se instalan mediante el
gestor de la distribución, que elige su arquitectura; conserva la pregunta
antes de usar `sudo`. ARM de 32 bits y Windows sin WSL no están admitidos.

En WSL, clone el repositorio dentro de su carpeta de Linux (`~`), no en
`/mnt/c`. La instalación completa en WSL ARM64 queda pendiente de una prueba
en un equipo real; se han verificado el artefacto oficial y la selección de
arquitectura sin ejecutar binarios ARM en el equipo x86_64.

Antes de instalar, actualiza WSL desde PowerShell de Windows con
`wsl --update` y luego `wsl --shutdown` (`wsl --version` debe indicar 3.0.5 o
posterior). Con un WSL antiguo, al abrir o mostrar la IA se cuela texto como
`0c0c/...` en el editor y puede borrar código. Si te pasa, `u` lo deshace.

```sh
git clone https://github.com/isaiasfl/entorno-nvim.git
cd entorno-nvim
./scripts/instalar-alumno.sh
```

Si prefiere una sola orden, hace lo mismo y actualiza si ya lo tenía:

```sh
curl -fsSL https://raw.githubusercontent.com/isaiasfl/entorno-nvim/main/install.sh \
  | bash
```

Ese arranque solo descarga el repositorio y llama al instalador; todas las
versiones siguen verificándose con SHA-256 y las preguntas se leen del
terminal, no de la tubería.

Instala lo mismo para DWEC y SI (web, Bash, Python y Docker). Para actualizar
más adelante: `./scripts/actualizar.sh`. Si faltan programas del sistema,
muestra el comando y pregunta antes de usar `sudo`.

Este carril instala los paquetes básicos que falten (`git`, `tmux`, `fzf`,
`fd-find`, `ripgrep`, `curl`, `tar`, `xz-utils`, `shellcheck`, `python3` y
certificados), descarga Neovim y Node 24 locales y verificados e instala los plugins y servidores de
HTML, CSS, JSON, JavaScript, TypeScript y Tailwind con versiones fijadas. No
requiere el Neovim antiguo de Ubuntu y no usa un posible `nvim.exe` de Windows
heredado por WSL2.

El mismo perfil instala también Bash Language Server, ShellCheck, Python 3,
Pyright y los servidores de Dockerfile y Docker Compose; DWEC y SI reciben
el mismo entorno.

No instala Tree-sitter CLI, parsers externos, Pandoc, navegador, Poppler ni
LazyGit. Tampoco instala clientes de IA ni gestiona credenciales. Para comprobar
el estado sin modificar nada:

```sh
./scripts/instalar-alumno.sh --comprobar
```

Para abrir un proyecto (usa el perfil instalado, sin IA):

```sh
entorno-dev /ruta/al/proyecto
```

La terminal del perfil incluye `node`, `npm`, `npx` y el compilador `tsc`
fijado por el entorno. Para una comprobación rápida use `tsc --noEmit archivo.ts`.
Use `npx tsc` solamente cuando el proyecto declare `typescript` en sus
`devDependencies`; de lo contrario npm puede descargar el paquete homónimo
incorrecto llamado `tsc`.

La IA se podrá seleccionar solamente si el alumno ya tiene instalado y
configurado un cliente compatible. El editor y tmux funcionan sin él. El
instalador crea `~/.local/bin/entorno-dev` sin sobrescribir contenido ajeno y
avisa si hace falta añadir `~/.local/bin` al `PATH` de la terminal actual.

### Actualizar

Guarda tu trabajo y repite el mismo comando de la instalación: si el entorno
ya existe, lo actualiza.

```sh
curl -fsSL https://raw.githubusercontent.com/isaiasfl/entorno-nvim/main/install.sh | bash
```

Equivale a `./scripts/actualizar.sh` desde la carpeta `entorno-nvim`.

Si avisa de «archivos del entorno modificados» (suele ocurrir si un agente IA
se abrió dentro de `~/entorno-nvim` y lo editó), descarta esos cambios y
repite: `cd ~/entorno-nvim && git restore .`

La primera vez, si tu copia aún no tiene `actualizar.sh`:
`git pull --ff-only && sh scripts/actualizar.sh`. Si Git avisa de cambios
locales, consérvelos o consulte al profesor antes de descartarlos.

### Qué te ayuda

| Lenguaje | Errores y completado | Plantillas (`Espacio s`) | Formato al guardar | Ejecutar (`Espacio r`) |
| --- | --- | --- | --- | --- |
| HTML, CSS, JSON | Sí | HTML y CSS | Sí | — |
| JavaScript, TypeScript, React | Sí (TS en español) | Sí | Sí | JS y TS |
| Tailwind | Si el proyecto lo usa | — | — | — |
| Bash | Sí, con ShellCheck | Sí | Con shfmt | Sí |
| Python | Sí | Sí | Con ruff¹ | Sí |
| Dockerfile, Compose | Sí | Sí | Dockerfile | — |

¹ **Ruff es opcional y no viene en los repositorios de Debian 13 ni Ubuntu
26.04.** El entorno lo instala automáticamente como binario oficial verificado dentro
de `.tools/`, sin `sudo`, sin `pip` y sin tocar el sistema. Si por lo que sea
falta, Python conserva errores, completado y ejecución; solo se pierde el
formato al guardar, y se repara así:

```sh
./scripts/instalar-ruff.sh
```

El servidor antiguo `ruff-lsp` está obsoleto: este entorno usa `ruff server`,
integrado en el propio binario desde la versión 0.5.3.

**Pulsa `Espacio` y espera: el menú muestra todo.**

| Tecla | Qué hace |
| --- | --- |
| `Espacio r` | Ejecutar este archivo (Bash, Python, JS, TS) en la terminal de abajo |
| `Espacio s` | Insertar plantilla: lista con buscador |
| `Espacio l` | Código: definición, documentación, usos, renombrar, arreglos, formatear |
| `Espacio t` | Texto: duplicar, borrar, copiar, mover, comentar línea… (con su tecla nativa) |
| `Espacio b` | Archivos abiertos: lista, siguiente, anterior, cerrar |
| `Espacio f` | Buscar archivos y texto |
| `Espacio o` | Ortografía: corregir, siguiente falta, añadir palabra |
| `Espacio e` / `Espacio E` | Explorador / localizar el archivo actual |
| `Espacio u` | Opciones: tema, formato al guardar, ortografía |
| `Espacio ?` | Ayuda completa de teclas |

**Comentar:** `Ctrl+/` comenta la línea o la selección (como en VS Code);
también `gcc` (línea) y `gc` tras seleccionar con `v` o `V`.

**Documentar funciones (JS/TS):** escribe `/**` justo encima de una función
real (no comentada) y pulsa Enter: se genera el JSDoc con sus parámetros.

Las opciones de `Espacio t` muestran entre paréntesis la tecla nativa de Vim
(`dd`, `yy`, `gcc`...): así puedes aprenderla y usarla directamente.
`Espacio uf` desactiva el formato al guardar si alguna vez molesta. JS, TS, HTML,
CSS y JSON se formatean con Prettier, igual que en VS Code; si tu proyecto tiene
`.prettierrc`, se usa su estilo.

### Bash: ShellCheck es imprescindible

En Bash, todos los errores y avisos los detecta ShellCheck. El instalador
lo exige; si falta, Neovim avisa al abrir un `.sh`. Compruébalo con
`shellcheck --version`.

### Ortografía en español e inglés

Se activa sola en Markdown, texto y mensajes de commit (no en el código).
Las faltas salen en rojo y subrayadas. Pulsa `Espacio o` y el menú muestra
las opciones: `c` corregir (elige una sugerencia), `n`/`p` falta siguiente o
anterior, `a` añadir palabra como correcta, `t` activar o desactivar. No necesita `hunspell`: el
diccionario de Neovim se descarga verificado dentro del entorno.

## Instalación completa (avanzada)

Esta guía instala el entorno **sin `sudo`**, sin sustituir tu Neovim y sin tocar
tu configuración personal de tmux, Neovim o shell. Todo queda dentro de la
carpeta del repositorio clonado.

## 1. Requisitos del sistema

El instalador solo necesita herramientas básicas. Copia el comando que
corresponda a tu plataforma en una terminal (esto sí usa `sudo` y lo decides tú):

| Plataforma | Comando orientativo |
| --- | --- |
| Debian / Ubuntu / WSL2 (Ubuntu) | `sudo apt install git tmux fzf fd-find ripgrep lazygit chromium poppler-utils curl unzip build-essential` |
| Arch / CachyOS / Omarchy | `sudo pacman -S git tmux fzf fd ripgrep lazygit chromium poppler curl unzip base-devel` |
| macOS | `brew install git tmux fzf fd ripgrep lazygit poppler` |

- **Node no hace falta instalarlo**: el propio instalador descarga Node 24 LTS
  verificado dentro del repositorio.
- **Pandoc es opcional** (solo para exportar Markdown a PDF en el perfil
  `profesor`).
- En **WSL2**, el navegador es opcional: sin él funciona todo salvo la
  exportación a PDF y el visor externo.

## 2. Clonar e instalar

```sh
git clone https://github.com/isaiasfl/entorno-nvim.git
cd entorno-nvim
./scripts/instalar.sh
```

Un solo comando hace todo:

1. Comprueba qué falta y separa **imprescindibles** de **opcionales**.
2. Descarga e instala sin `sudo` todo lo que va dentro del repositorio: Node 24
   LTS verificado, Neovim, LuaLS, tree-sitter, plugins, parsers y servidores LSP.
3. Si faltan paquetes **imprescindibles del sistema** (git, tmux, fzf, lazygit,
   Chromium…), muestra el comando exacto de tu distribución y se detiene.
4. Al terminar ejecuta `comprobar-requisitos.sh` y resume el estado.

`instalar.sh` es repetible: si algo ya está correcto, lo conserva. Los
**opcionales** (Pandoc, poppler) no bloquean; solo avisan.

### Si quieres que instale también los paquetes del sistema

```sh
./scripts/instalar.sh --sistema
```

Muestra el comando (`sudo apt install …` o `sudo pacman -S …`), **pide
confirmación** y solo entonces lo ejecuta con `sudo`. Es la forma cómoda de no
copiar comandos a mano.

### Solo quiero un diagnóstico

```sh
./scripts/comprobar-requisitos.sh
```

Este comando **no instala nada**: únicamente lee el estado y clasifica cada
componente en `OK`, `FALTA` (imprescindible) u `OPCIONAL`.

## 3. Abrir tu proyecto

Vuelve a tu carpeta de trabajo y lanza el entorno apuntando a ella:

```sh
cd /ruta/a/mi-proyecto
/ruta/a/entorno-nvim/bin/entorno-dev
```

O en un solo paso, desde cualquier carpeta:

```sh
/ruta/a/entorno-nvim/bin/entorno-dev /ruta/a/mi-proyecto
```

Con el comando instalado en el PATH, basta con `entorno-dev .` desde la carpeta
que quieres abrir. El punto significa «esta carpeta», también si es un
ejercicio dentro de un repositorio Git; no sube a la raíz del repositorio.
En WSL, ejecútalo en la terminal Linux después de comprobar la ruta con `pwd`.

El entorno se niega a abrir tu carpeta personal (`~`) o la propia carpeta
`entorno-nvim` como proyecto: entra antes en la carpeta del ejercicio.

```sh
mkdir -p ~/dwec/ejercicio1 && cd ~/dwec/ejercicio1
entorno-dev --perfil dwec --ia=pi .
```

Con `--ia=pi` aparece el panel AGENTE a la derecha. `[--]` junto a un agente
significa que no está instalado en tu equipo; `[OK]`, que se puede usar.

Si prefieres `entorno`, un alias de Bash/Zsh que conserva la carpeta y los
argumentos es `alias entorno='entorno-dev'`. Un alias que antes haga
`cd ~/entorno-nvim` cambia lo que significa `.` y abre la carpeta equivocada.
Comprueba qué ejecuta el tuyo con `type entorno`. Para descartar el alias,
prueba directamente `entorno-dev .`.

Si ya hay una sesión de esa carpeta, recupera sus paneles y archivos abiertos.
Si dentro de ella cambiaste de directorio, reconectar conserva ese estado.

- Sin opciones usa el perfil del alumnado, sin IA: editor arriba y terminal
  abajo.
- `--perfil inicial` o `--perfil profesor` cambian el perfil solo para esa sesión.
- `--sin-tmux` abre solo Neovim; `--sin-ia` omite el panel de agente.
- `--elegir` abre el selector de proyectos.

Para abrir un archivo concreto sin tmux:

```sh
/ruta/a/entorno-nvim/scripts/arrancar.sh index.html
```

## 4. Atajos imprescindibles

| Atajo | Acción |
| --- | --- |
| `Ctrl-a g` | Abrir lazygit en la raíz del proyecto |
| `Ctrl-a ?` | Ayuda contextual por categorías |
| `Ctrl-a P` | Selector de proyectos (popup) |
| `Ctrl-a h/j/k/l` | Navegar entre paneles de tmux |
| `Ctrl-h/j/k/l` | Navegar entre splits de Neovim |
| `Espacio` y esperar | Ver ayuda de los atajos disponibles |
| `<leader>w` | Guardar (`leader` es `Espacio`) |
| `<leader>gg` | Lazygit desde Neovim |
| `gd`, `grr`, `grn`, `K` | Definición, referencias, renombrar, ayuda |
| `gl` / `<leader>ld` | Diagnósticos de la línea / de todo el archivo |
| `<leader>lj` o `/**` + `Enter` | Generar JSDoc desde la función JS/TS |
| `cabts` o `!` + `Ctrl+j` | Insertar cabecera TypeScript o plantilla HTML |
| `<leader>ut` | Cambiar tema visual |
| `Espacio o` | Ortografía: menú con corregir, siguiente falta, añadir palabra |
| `<leader>mp` / `<leader>mv` | Generar PDF / generar y ver |
| Clic en `▾` / `▸` o `za` | Plegar o desplegar una función, bucle o bloque (`zc` cierra, `zo` abre) |
| `ciw` sobre `h4` y escribir `h3` | Cambiar una etiqueta HTML: el cierre `</h4>` cambia solo (con `r` no) |
| `:EntornoInfo` | Comprobar que todo está instalado (✓/✗ y «TODO CORRECTO») |

La línea naranja vertical marca el bloque `{ }` donde está el cursor.

La lista completa está en [guia-completa-teclas.md](guia-completa-teclas.md).

## 5. Solución de problemas

### Aparece `ruff_lsp is deprecated`

Es un aviso del servidor antiguo de Ruff, no de este entorno. `ruff-lsp` fue
sustituido por el servidor nativo (`ruff server`), incluido en el binario de
Ruff desde la 0.5.3. Este entorno ya usa el nativo.

Si aparece, cierre el editor y ejecute:

```sh
./scripts/instalar-ruff.sh
```

Deja `ruff` verificado en `.tools/` y el aviso desaparece. Si tenía `ruff-lsp`
instalado con `pip`, puede desinstalarlo: ya no se usa.

### No salen los colores ni las sugerencias de Tailwind

Tailwind se activa si junto al `.html` (o en una subcarpeta como `css/`) hay
un CSS con:

```css
@import "tailwindcss";
```

No hace falta npm ni `node_modules`. Si usas un proyecto con npm, instala la
dependencia: `npm install tailwindcss`. Después cierra y vuelve a abrir el
archivo. Los colores aparecen sobre clases como `bg-red-500` y las sugerencias
al escribir `class="bg-`.

### Iconos de la terminal

Si en el menú, en el árbol de archivos o en la barra inferior ves cuadros,
huecos o signos raros en lugar de iconos, **no está roto**: falta una fuente
Nerd Font en la terminal. El texto y todas las funciones siguen igual.

Dos salidas:

1. Seguir sin iconos, sin instalar nada: escribe `:EntornoIconos 0` dentro del
   editor. La elección se guarda en `.xdg/iconos`. Para una sola sesión también
   vale `ENTORNO_ICONOS=0 entorno-dev .`
2. Instalar la fuente y conservar los iconos. Después, `:EntornoIconos 1` para
   volver a activarlos.

| Terminal | Dónde se instala la fuente |
|---|---|
| Windows Terminal con WSL2 | En **Windows**, no dentro de Ubuntu |
| Terminal integrada de VS Code | En **Windows**, con un ajuste de VS Code |
| GNOME Terminal, Konsole, Alacritty, Kitty | En la distribución de Linux |

#### Windows con WSL2 (Windows Terminal)

Primero, usa **Windows Terminal**, no la consola antigua que abre Ubuntu por
defecto (la que tiene «Propiedades» y no tiene pestañas). En la antigua se ven
`Isa├¡as` en lugar de `Isaías` y bordes como `ÔöÇÔöÇ`, y ninguna fuente lo
arregla. En Windows Terminal: `Ctrl+,` → **Inicio** → **Aplicación de terminal
predeterminada**: Windows Terminal, y **Perfil predeterminado**: Ubuntu.

1. Descarga `JetBrainsMono Nerd Font` desde
   <https://www.nerdfonts.com/font-downloads> y descomprime el `.zip`.
2. Selecciona los archivos `.ttf`, botón derecho e **Instalar para todos los
   usuarios** (o «Instalar» si no eres administrador).
3. En Windows Terminal, `Ctrl+,` → perfil de Ubuntu → **Apariencia** →
   **Tipo de letra** → `JetBrainsMono Nerd Font`.
4. Cierra la terminal por completo y abre de nuevo `entorno-dev`.

Una fuente instalada dentro de Ubuntu no cambia nada: quien dibuja los
caracteres es Windows Terminal.

#### VS Code con WSL2

Añade en la configuración de usuario, no en la del proyecto:

```json
"terminal.integrated.fontFamily": "JetBrainsMono Nerd Font"
```

#### Linux

En CachyOS/Arch basta con `sudo pacman -S ttf-jetbrains-mono-nerd`. En el
resto, descarga el `.zip` de la misma página (o con `curl -LO
https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip`,
y `unzip JetBrainsMono.zip`) y cópiala:

```sh
mkdir -p ~/.local/share/fonts
cp JetBrainsMono*.ttf ~/.local/share/fonts/
fc-cache -f
```

Después elige la fuente en las preferencias de tu terminal.

#### Comprobar qué ocurre

Dentro del editor, `:EntornoIconos` sin argumentos muestra el estado y una
línea de muestra. Si la muestra se ve bien, la fuente sirve; si salen cuadros,
no. El comando no instala ni modifica nada fuera del repositorio.

**El instalador dice que falta Node o Corepack.**
Ejecuta `./scripts/instalar-node.sh`. Descarga Node 24 LTS verificado dentro de
`.tools/`. Si tu arquitectura no tiene artefacto fijado, instala Node 24 por tu
cuenta y vuelve a probar.

**En WSL2 no hay portapapeles del sistema.**
Si no usas WSLg, instala `win32yank` o comprueba que `clip.exe` y
`powershell.exe` están en el `PATH`. El entorno los detecta automáticamente.

**No se genera el PDF en WSL2.**
Falta un navegador. Instala `chromium` dentro de la distribución o usa Linux
nativo/macOS para el perfil `profesor`. El resto del entorno funciona igual.

**Windows, WSL2 o la ruta tienen espacios.**
El entorno admite rutas con espacios; escríbelas entre comillas.

**Aparece `^M` al final de las líneas o todos los archivos salen modificados.**
Git para Windows convirtió los finales de línea. Ejecuta
`./scripts/actualizar.sh` (o, la primera vez,
`git pull --ff-only && sh scripts/actualizar.sh`): los corrige. Si Git
impide avanzar por cambios locales, consérvelos o consulte al profesor.

**El entorno está en `/mnt/c/...` (WSL2).**
Clónalo en tu carpeta de Linux (`cd ~ && git clone ...`): las carpetas de
Windows son lentas y no admiten los sockets de Neovim.

**He movido o vuelto a clonar la carpeta `entorno-nvim`.**
Cierra las sesiones antiguas con `tmux -L entorno-nvim kill-server` y repite
el instalador desde la carpeta nueva. Si la copia anterior ya no existe, el
comando `entorno-dev` se redirige solo; si existe, se pregunta antes.

**Quiero que `entorno-dev` esté en el `PATH`.**
Los instaladores ya lo preparan. Para repararlo: `./scripts/instalar-entorno-dev.sh`. Crea el enlace en
`~/.local/bin` sin sobrescribir nada ajeno.

**Uso ARM (Apple Silicon o WSL2 sobre ARM).**
Node sí se instala, pero Neovim, LuaLS y tree-sitter solo tienen artefacto
fijado para Linux/Windows x86_64 y macOS. Instálalos aparte y pásalos con
`NVIM_BIN` y `LUALS_BIN`.

## 6. Qué no hace

- Sin `--sistema` no ejecuta `sudo` ni instala paquetes del sistema.
- No reemplaza `~/.config/nvim` ni `~/.tmux.conf`.
- No descarga scripts remotos tipo `curl | sh`; cada descarga se verifica con
  SHA-256.
- No actualiza nada de forma automática.

### Ayuda, bloques y plantillas habituales

`Espacio ?` o F1 abre una ayuda de teclas; q o Esc la cierra. Puede desplazarse
con j/k. En modo normal, `ciw` cambia la palabra y permite escribir; `diw` la
borra; `viw` la selecciona. Dentro de las llaves de una función, `di{` borra su
contenido y `ci{` lo cambia. `da{` incluye las llaves, pero no la declaración.
`c` significa cambiar, `d` borrar y `v` seleccionar visualmente.

`za` alterna el pliegue bajo el cursor; `zc` cierra, `zo` abre, `zM` cierra todos
y `zR` abre todos. Inicialmente el código se muestra abierto.

En HTML: `!`, div, section, article, header, footer, main, nav, p, h1, h2, span,
ul, ol, li, table, thead, tbody, tr, td, th, form, input, label, select, option,
textarea, button, a, img, link:css, script:src y meta:vp.
En JSX/TSX: `rafce`, `rfce`, `rafc`, `rfc`, `us`/useState, `ue`/useEffect,
`ur`/useRef, `um`/useMemo, `uc`/useCallback, imp y clg. Los hooks requieren
importar su nombre desde react. En `us`/useState, al escribir el nombre en el
primer campo (`data`) el segundo se rellena solo (`setData`). Use Ctrl+j en insertar para ver o expandir
plantillas y Ctrl+l/Ctrl+h para pasar entre sus campos. No es Emmet: las
expresiones como `ul>li*5` no se expanden.

La ayuda incluye el esquema `h ← j ↓ k ↑ l →`, movimientos por palabras (`w`,
`b`, `e`), búsquedas en una línea (`f`, `t`, `;`, `,`) y `jk` rápido para salir
de insertar, además de Esc. El completado LSP se solicita también al escribir
letras, conservando los disparadores propios del servidor. Ctrl+Space solicita
sugerencias; Ctrl+n/Ctrl+p permite completar palabras del texto sin LSP.

### Acceso permanente al comando

Al terminar, ambos instaladores ofrecen añadir `~/.local/bin` al PATH.
Muestran el archivo de Bash, Zsh o Fish que se modificará y piden `s` para
aceptar. Enter rechaza. Guardan copia de un archivo existente y no duplican
su propia entrada. Abra una terminal nueva para usar `entorno-dev`.
En ejecuciones no interactivas o con una shell desconocida, no lo modifican.
`--yes` solo omite la pausa de inicio; no acepta este cambio de la shell.
