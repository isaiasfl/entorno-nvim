# nevi como editor secundario

[nevi](https://github.com/anthonyamaro15/nevi) es un editor en Rust con teclas
de Vim. No ejecuta Lua ni plugins: aquí solo se reproducen con TOML las teclas y
opciones de `entorno-nvim` que admite. Probado con nevi 0.4.1.

```bash
./scripts/desplegar-nevi.sh
```

Copia `nevi/*.toml` a `~/.config/nevi`, con la ruta real del repositorio. Si un
fichero distinto ya existe, queda como `nombre.toml.copia-FECHA`. Para volver
atrás, renombrar la copia a su nombre original.

Usa Prettier y los servidores de `tools/` (instalados por `scripts/instalar.sh`).
Python se formatea solo si `ruff` está en el PATH.

## Diferencias con Neovim

- No existen: `jk`, snippets, Emmet, ortografía, plegado, PDF, `Espacio r`,
  envío de contexto a la IA, autoguardado al cambiar de archivo, Tailwind,
  ESLint, mensajes de TypeScript en español.
- Los atajos con `Espacio` no funcionan sobre una selección.
- `<` y `>` en visual pierden la selección, y nevi no la recupera mapeando.
- `Alt+Shift+k` y `Espacio t k` en la última línea suben dos líneas (`u` deshace).
- `Espacio tj`, `tk`, `tr` y `tx` sustituyen a los atajos de terminales de nevi.
