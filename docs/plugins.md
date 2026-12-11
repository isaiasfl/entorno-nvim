# Plugins, búsqueda y exploración

## Alcance

La configuración incorpora únicamente:

- `lazy.nvim`, gestor directo de plugins;
- `fzf-lua`, método principal para buscar archivos, texto y buffers;
- `nvim-tree.lua`, exploración jerárquica y operaciones sobre archivos;
- `nvim-web-devicons`, iconos de tipo de archivo usados por nvim-tree;
- `catppuccin/nvim`, Catppuccin Mocha y sus integraciones visuales;
- `folke/tokyonight.nvim`, variante Tokyo Night `night`;
- `rebelot/kanagawa.nvim`, variante Kanagawa `wave`;
- siete temas adicionales: Gruvbox, Rosé Pine, Everforest, Nightfox, GitHub, One Dark y VS Code;
- `mini.pairs`, cierre automático mínimo de pares al escribir;
- `nvim-ts-autotag`, autocierre y autorrenombrado de etiquetas HTML/JSX/TSX;
- `nvim-lspconfig`, catálogo de configuraciones para el cliente LSP nativo.

No incluye Mason, motores externos de completado, plugins Git o de IA ni
depuración. Tree-sitter y LSP se documentan por separado en
[treesitter.md](treesitter.md) y [lsp.md](lsp.md).

## Dependencias

| Componente | Tipo | Función |
| --- | --- | --- |
| Neovim 0.12.4 | Existente | Ejecuta y comprueba la configuración |
| Git 2.47.3 | Existente | Descarga los repositorios de plugins |
| fzf 0.60 | Existente | Filtra y presenta resultados interactivamente |
| ripgrep 15.2 | Existente | Lista archivos y busca texto en el proyecto |
| chafa | Externa opcional | Previsualiza imágenes desde fzf-lua |
| lazy.nvim | Directa | Gestiona instalación, carga y lockfile |
| fzf-lua | Directa | Proporciona los tres selectores |
| nvim-tree.lua | Directa | Muestra el árbol y opera sobre archivos |
| nvim-web-devicons | Directa de nvim-tree | Aporta glifos y colores por tipo de archivo |
| catppuccin/nvim | Directa | Catppuccin Mocha con grupos TS/LSP e integraciones de plugins |
| folke/tokyonight.nvim | Directa | Tokyo Night, variante `night` |
| rebelot/kanagawa.nvim | Directa | Kanagawa, variante `wave` |
| ellisonleao/gruvbox.nvim, rose-pine/neovim, neanias/everforest-nvim | Directas | Paletas Gruvbox, Rosé Pine y Everforest |
| EdenEast/nightfox.nvim | Directa | Paleta Nightfox |
| navarasu/onedark.nvim, Mofiqul/vscode.nvim | Directas | Paletas One Dark y VS Code |
| Mofiqul/dracula.nvim, gbprod/nord.nvim, maxmx03/solarized.nvim, loctvl842/monokai-pro.nvim | Directas | Paletas Dracula, Nord, Solarized Dark y Monokai Pro |
| Shatur/neovim-ayu, marko-cerovac/material.nvim, AlexvZyl/nordic.nvim | Directas | Paletas Ayu, Material Deep Ocean y Nordic |
| scottmckendry/cyberdream.nvim, kepano/flexoki-neovim, nyoom-engineering/oxocarbon.nvim | Directas | Paletas Cyberdream, Flexoki y Oxocarbon |
| mini.nvim | Directa | Proporciona únicamente el módulo `mini.pairs` |
| nvim-ts-autotag | Directa | Gestiona pares de etiquetas mediante Tree-sitter |
| nvim-lspconfig | Directa | Aporta configuraciones de servidores LSP |

`nvim-web-devicons` queda fijado por commit y se carga junto a nvim-tree. Sus
glifos requieren una Nerd Font configurada en el terminal; si el módulo no puede
cargarse, nvim-tree conserva su glifo genérico y sigue funcionando. Ninguno de
estos plugins ejecuta un proceso de construcción; Git solo descarga sus
repositorios.

Los diez temas son dependencias directas, cargadas bajo demanda y fijadas por
commit en `lazy-lock.json`. Se conservan los tres existentes y se añaden siete
familias distintas para ofrecer paletas cálidas, frías y conocidas. La alternativa
sin dependencias limitaría la variedad y las integraciones de sintaxis y plugins.

`<leader>ut` usa `vim.ui.select()` con fzf-lua. La elección reside en
`$XDG_STATE_HOME/entorno-nvim/theme`, nunca en un archivo versionado. Catppuccin
Mocha sigue siendo el valor por defecto y las elecciones anteriores siguen siendo
válidas. Consulte [temas visuales](temas-visuales.md) para comparar las opciones.

## Atajos

| Atajo | Acción | Función de fzf-lua |
| --- | --- | --- |
| `<leader>ff` | Buscar archivos | `files()` |
| `<leader>fg` | Buscar texto en el proyecto | `live_grep()` |
| `<leader>fb` | Ver buffers abiertos | `buffers()` |

La búsqueda de archivos ejecuta explícitamente `rg --files`, incluye archivos
ocultos y respeta `.gitignore`. Además excluye `.git`, `node_modules`, `.next`,
`dist`, `build`, `coverage` y `.cache` aunque alguno haya dejado de estar
ignorado en un proyecto. No oculta `.github`, `public` ni archivos de
configuración. La búsqueda de texto usa ripgrep y respeta sus reglas normales
de exclusión.

Cuando `chafa` está disponible, el panel de `<leader>ff` previsualiza archivos
AVIF, GIF, JPEG, PNG, SVG y WebP. Ghostty soporta el protocolo gráfico necesario
en macOS y Linux; `chafa` también puede degradar la imagen a símbolos del
terminal. No se añade otro plugin de Neovim y, si falta el ejecutable, la
búsqueda y apertura de archivos siguen funcionando.

La dependencia puede instalarse manualmente según el sistema:

```sh
brew install chafa             # macOS
sudo apt install chafa         # Debian/Ubuntu
sudo pacman -S chafa           # Arch/CachyOS
```

## Controles dentro de fzf-lua

| Tecla | Acción |
| --- | --- |
| `Ctrl+j` o flecha abajo | Bajar una posición |
| `Ctrl+k` o flecha arriba | Subir una posición |
| `Enter` | Abrir el elemento seleccionado |
| `Esc` | Cerrar fzf-lua |

Estos controles se convierten en enlaces internos del proceso `fzf` y solo
existen mientras su interfaz está abierta. Fuera de `fzf-lua`, `Ctrl+h/j/k/l`
conservan los atajos globales para cambiar entre ventanas de Neovim.

## Explorador nvim-tree

Usa fzf-lua cuando conozcas parte del nombre del archivo o del texto buscado:
es la ruta rápida y principal. Usa nvim-tree cuando necesites entender la
estructura de carpetas o crear, renombrar y borrar elementos en su contexto.

| Atajo | Acción |
| --- | --- |
| `<leader>e` | Abrir o cerrar el árbol |
| `<leader>E` | Abrir el árbol y enfocar el archivo actual |

`<leader>E` realiza una revelación puntual. No activa seguimiento permanente,
no cambia la raíz del árbol y avisa si el buffer actual no es un archivo.
nvim-tree tampoco se abre automáticamente al iniciar ni al abrir un directorio.

### Controles dentro del árbol

| Tecla | Acción |
| --- | --- |
| `j` / `k` | Bajar / subir por los elementos |
| `Enter` | Abrir un archivo o expandir/contraer un directorio |
| `p` | Abrir o cerrar la vista previa del archivo seleccionado |
| `Ctrl+h/j/k/l` | Cambiar a la ventana situada en esa dirección |
| `a` | Crear un archivo; termina el nombre en `/` para crear un directorio |
| `r` | Renombrar el elemento seleccionado |
| `d` | Borrar el elemento seleccionado, previa confirmación |
| `g?` | Mostrar u ocultar la ayuda con todos los mapas efectivos |
| `q` | Cerrar el árbol |

La vista previa muestra hasta 500 líneas de texto. Para imágenes AVIF, GIF,
JPEG, PNG, SVG y WebP necesita `chafa` en el PATH; si falta, avisa sin alterar
el explorador. Las imágenes se representan mediante caracteres de color para
funcionar también dentro de Neovim y tmux, por lo que su detalle es limitado.
Pulse `p` para cerrar la vista antes de seleccionar otro archivo. Se omiten
archivos mayores de 10 MB. No se instala Chafa automáticamente; las órdenes de
instalación por plataforma figuran en la sección de búsqueda anterior.

Para pasar del árbol al archivo normalmente se usa `Ctrl+l`, porque el árbol
está a la izquierda. `Enter` abre el elemento en una ventana de edición y deja
el árbol disponible. Para volver al árbol se usa `Ctrl+h`. También puede
cerrarse con `q` desde el árbol o con `<leader>e` desde cualquier ventana.

Crear, renombrar y borrar solicitan entrada de forma explícita. El borrado y el
envío a la papelera mantienen confirmación, con respuesta negativa por defecto.
Los iconos de archivo conservan el color por tipo definido por devicons; los
nombres siguen los highlights normales de nvim-tree. Las carpetas usan sus
iconos y colores propios, sin iconos por nombre. La integración Git, los
diagnósticos, los indicadores de modificación, los filtros y los decoradores
visuales permanecen desactivados.

## Sustitución de netrw

`netrw`, el explorador incluido en Neovim, está desactivado para que no compita
con nvim-tree por los buffers de directorio. Se pierden `:Explore`, `:Vexplore`,
`:Sexplore`, la navegación al ejecutar `:edit .` y las funciones de navegación
o transferencia remota de netrw.

Para recuperarlo, elimina de `nvim/init.lua` estas dos asignaciones y reinicia
Neovim:

```lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
```

También cambia `disable_netrw` a `false` en la configuración de nvim-tree. La
convivencia es posible, pero no se adopta aquí porque dos exploradores tratando
de abrir directorios producen un comportamiento menos predecible.

## Pares automáticos

`mini.nvim` se carga al entrar por primera vez en modo insertar, pero solo se
inicializa `mini.pairs`. No se activa ningún otro módulo de la colección.

| Al escribir | Resultado |
| --- | --- |
| `(` | `()` |
| `[` | `[]` |
| `{` | `{}` |
| `"` | `""` |
| `'` | `''` |
| Acento grave (`\``) | Dos acentos graves |

El cursor queda entre ambos caracteres. Al escribir el cierre delante del
cierre ya generado, el cursor avanza sin duplicarlo. El comportamiento se
limita al modo insertar; no modifica la línea de comandos ni el terminal.

## Etiquetas automáticas

`nvim-ts-autotag` se limita a `html`, `javascriptreact` y `typescriptreact`.
Al escribir `>` cierra etiquetas HTML y componentes JSX/TSX que necesiten un
par. Al renombrar una etiqueta de apertura o cierre, actualiza su pareja al
salir del modo insertar. Las etiquetas vacías y autocontenidas no reciben un
cierre adicional; el cierre mediante una barra escrita manualmente permanece
desactivado.

Neovim, LSP y Tree-sitter reconocen y completan estas estructuras, pero no
coordinan de forma nativa su autocierre y autorrenombrado. El plugin requiere
Neovim 0.9.5 o posterior y un parser compatible; esta configuración tiene
Neovim 0.12.4 y parsers fijados para HTML, JavaScript, TypeScript y TSX.

No entra en conflicto con `mini.pairs`: este último administra `()`, `[]`,
`{}` y comillas, mientras que autotag solo añade comportamiento local para
`>` y las etiquetas. Tampoco modifica los mapas ni las APIs del completado LSP.

## Aislamiento y versiones

Los repositorios descargados se guardan bajo la raíz XDG seleccionada, por
ejemplo `.xdg/0.12.4/data/nvim/lazy`, nunca en la
instalación activa. Sus commits exactos quedan registrados en
`nvim/lazy-lock.json`, que sí se versiona.

`fzf-lua` crea un socket local para comunicarse con procesos headless. El script
de arranque dirige también `XDG_RUNTIME_DIR` a `.xdg/0.12.4/runtime` y aplica
permisos `0700`, manteniendo ese socket dentro del aislamiento.

Lazy no comprueba ni instala actualizaciones automáticamente. Una actualización
futura debe ejecutarse de forma explícita, revisar los cambios y volver a
ejecutar `./scripts/comprobar.sh` antes de aceptar el lockfile nuevo.

La comprobación genera un informe en `.xdg/0.12.4/checkhealth.txt`. El script
invoca explícitamente la salud de `fzf-lua`; `checkhealth` comprueba además
`nvim-treesitter`, sus ocho parsers externos y el binario de Tree-sitter fijado.
