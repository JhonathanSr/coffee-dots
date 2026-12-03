# Cheatsheet: VS Code → Neovim (LazyVim)

`<leader>` = **Espacio**. Pulsa Espacio y espera: `which-key` te muestra todo.
Aprende lo básico con `:Tutor`.

## Archivos y búsqueda
| VS Code | Neovim |
|---|---|
| `Ctrl+P` (archivos) | `<leader><space>` o `<leader>ff` (root) · `<leader>fF` (cwd) |
| Buffers abiertos | `<leader>,` · `<leader>fb` |
| `Ctrl+Shift+F` (buscar en proyecto) | `<leader>sg` (root) · `<leader>/` |
| Buscar en carpeta actual | `<leader>sG` |
| Buscar en buffer | `<leader>sb` |
| Explorador lateral | `<leader>e` (neo-tree) |
| Buscar y reemplazar global | `<leader>sr` (grug-far) |
| Guardar / cerrar buffer / salir todo | `:w` · `<leader>bd` · `<leader>qq` |

## Navegación de código (LSP)
| VS Code | Neovim |
|---|---|
| `F12` ir a definición | `gd` |
| Ir a definición en preview | `gpd` |
| `Shift+F12` referencias | `grr` (preview: `gpr`) |
| `Ctrl+Space`/hover | `K` · tipo: `grt` |
| `F2` renombrar | `grn` o `<leader>cr` |
| `Ctrl+.` code action | `gra` o `<leader>ca` |
| `Ctrl+Shift+O` símbolos | `<leader>ss` · workspace: `<leader>sS` · outline: `<leader>cs` |
| Formatear | `<leader>cf` |

## Diagnósticos
| VS Code | Neovim |
|---|---|
| Panel Problems | `<leader>xx` (Trouble) |
| Diagnósticos del buffer | `<leader>sd` · `<leader>xX` |
| Error bajo el cursor | `<C-w>d` |

## Git
| VS Code | Neovim |
|---|---|
| Source Control | `<leader>gs` (Git Status) |
| Ver diff | `<leader>gd` |
| Lazygit | `<leader>gg` (root) · `<leader>gG` (cwd) |
| Stash / Git explorer | `<leader>gS` · `<leader>ge` |

## Debug (F5/F9…)
| VS Code | Neovim |
|---|---|
| `F9` breakpoint | `<leader>db` |
| `F5` continuar | `<leader>dc` |
| `F10` step over | `<leader>dO` |
| `F11` step into | `<leader>di` |
| `Shift+F11` step out | `<leader>do` |

Adaptadores listos: `pwa-node`, `pwa-chrome`, `python` (debugpy). Reutiliza `.vscode/launch.json`.
Python: `<leader>dPt` método de test · `<leader>dPc` clase de test. Necesita un venv
activo (`VIRTUAL_ENV`) o el intérprete del proyecto.

## Terminal y sesiones
| VS Code | Neovim |
|---|---|
| `` Ctrl+` `` | `<leader>ft` (root) · `<leader>fT` (cwd) |
| Ocultar terminal | `<C-/>` |
| Sesiones | `<leader>qs` (restaurar) · `<leader>qS` (elegir) · `<leader>ql` (última) |
| Zen mode | `<leader>uz` |

## Pendientes conocidos
- **Tests Karma**: ya corren. `CHROME_BIN` apunta a Chrome for Testing de puppeteer.
  La suite completa (493 specs) necesita heap grande o Node muere con OOM:
  `NODE_OPTIONS=--max-old-space-size=12288 npx ng test --watch=false --browsers=ChromeHeadless --source-map=false`.
  465 de esas specs son boilerplate de `ng generate` sin providers; son las que fallan
  (las 10 specs reales pasan completas). Para correr solo un módulo sin compilar las 493,
  el `--ts-config` scoped necesita el `--include` acompañándolo:
  `--ts-config tsconfig.spec.r2.json --include src/app/modules/<modulo>`.
- **Multi-cursor** (`<C-n>`): el keymap no quedó verificado; revisar `vim-multiple-cursors`.
