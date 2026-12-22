# nvim

Personal Neovim configuration, written in Lua.

## Requirements

- Neovim 0.11.0 or newer
- Git
- Internet access for the initial plugin installation

Mason installs the configured Rust (`rust_analyzer`) language server. The
TypeScript server (`ts_ls`) is installed when Node.js and `npm` are available
in Neovim's `PATH`; otherwise it is skipped with a warning. Other optional
features need their own tools: a C compiler for Tree-sitter parsers, CMake and
a C++ toolchain for CMake projects, `black` for Python formatting,
`tmux-sessionizer` for its shortcut, and `colcon` for the ROS build shortcut.
Debugging needs debugpy for Python and the configured cpptools adapter at
`/opt/cpptools/extension/debugAdapters/bin/OpenDebugAD7` for C++.

## Fresh installation

1. Clone this repository to Neovim's configuration directory:

   ```sh
   git clone https://github.com/ipujol10/nvim.git ~/.config/nvim
   ```

2. Start Neovim. The configuration automatically installs
   [lazy.nvim](https://github.com/folke/lazy.nvim) on its first run.

3. Install the configured plugins:

   ```vim
   :Lazy sync
   ```

4. Restart Neovim after the installation finishes. On the first launch,
   unavailable plugins are skipped so you can complete plugin installation.

To update plugins later, run `:Lazy sync` again.

If Tree-sitter was already installed from its incompatible `main` branch, run
`:Lazy update nvim-treesitter` once and restart Neovim.

## Features and key mappings

The leader key is **Space**. Mappings below are mostly in normal mode unless
noted.

### Navigation and editing

| Mapping | Action |
| --- | --- |
| `<leader>pv` | Open the file explorer |
| `<C-d>` / `<C-u>` | Scroll down/up half a page and keep the cursor centered |
| `J` / `K` in visual mode | Move the selected lines down/up |
| `<leader>y` / `<leader>Y` | Yank to the system clipboard (selection / line) |
| `<leader>p` in visual mode | Replace selection without overwriting the yank register |
| `<leader>d` | Delete without overwriting the yank register |
| `<leader>s` | Start a current-buffer substitution for the word under the cursor |
| `<leader><leader>` | Source (reload) the current file |
| `<leader>u` | Toggle UndoTree |
| `<leader>zz` / `<leader>zZ` | Toggle Zen Mode with line numbers / without line numbers |

### Search (Telescope)

| Mapping | Action |
| --- | --- |
| `<leader>pf` | Find files |
| `<C-p>` | Find Git-tracked files |
| `<leader>ps` | Search text (enter a search term when prompted) |
| `<leader>vh` | Search Neovim help tags |

### Language tools

LSP servers are installed through Mason. Rust gets diagnostics, completion,
navigation, and code actions; TypeScript gets the same when Node.js and `npm`
are available and its server is installed.
Completion suggestions appear while typing; LuaSnip provides snippet support.
Tree-sitter highlighting is enabled for C and Lua. Treesitter Context shows the
current code context in supported code buffers; it is disabled for Markdown.
Install another parser with `:TSInstall <language>`.

| Mapping | Action |
| --- | --- |
| `gd` | Go to definition |
| `K` | Show symbol hover information |
| `<leader>vws` | Search workspace symbols |
| `<leader>vd` | Show the diagnostic under the cursor |
| `[d` / `]d` | Go to the previous/next diagnostic |
| `<leader>vca` | Show code actions |
| `<leader>vrr` | Find references |
| `<leader>vrn` | Rename symbol |
| `<C-h>` in insert mode | Show signature help |
| `<leader>f` | Format the current buffer using its LSP server |
| `<leader>xq` | Open the quickfix list in Trouble |
| `<leader>ri` in visual mode | Inline the selected variable (refactoring.nvim) |

### Git and file lists

- `<leader>gs` opens the Fugitive Git status view. In that view, `<leader>p`
  pushes, `<leader>P` pulls with rebase, and `<leader>t` starts an upstream
  push command.
- `<leader>a` adds the current file to Harpoon; `<C-e>` opens its file list.
  Use `<C-h>`, `<C-t>`, `<C-n>`, or `<C-s>` to jump to Harpoon slots 1–4.
- Vim Surround uses its usual `ys`, `ds`, and `cs` mappings to add, delete, or
  change surrounding characters.

### CMake and debugging

In a CMake project, use `<leader>cg` to generate, `<leader>cx` to clean and
generate, `<leader>cb` to build, `<leader>cr` to run, and `<leader>cd` to
debug. `<leader>cy`, `<leader>ct`, and `<leader>cl` select the build type,
build target, and launch target. `<leader>co` / `<leader>cc` open/close the
CMake console; `<leader>ci`, `<leader>cn`, and `<leader>cs` install, clean,
and stop.

For DAP debugging, `<F5>` toggles a breakpoint; `<A-h>` continues, `<A-i>`
steps into, `<A-j>` steps over, and `<A-o>` steps out. `<A-k>` evaluates the
expression under the cursor. DAP Virtual Text displays variable values inline.
Python and C++ require the adapters noted above.
`<leader>blk` runs `black` on the current Python file, and `<C-C>` runs the
configured `colcon` build command.

### Other

- Cloak masks values in `.env*`, `wrangler.toml`, and `.dev.vars` files while
  editing; it does not encrypt or change the files.
- The Rose Pine colorscheme is enabled with a transparent background. Clipboard
  mappings use Neovim's system clipboard, which requires an OS clipboard tool.
- `<C-f>` opens a tmux window running `tmux-sessionizer`.
- `<leader>x` adds executable permission to the current file.

## Configuration layout

- `init.lua` loads `lua/inaki/init.lua`.
- `lua/inaki/` contains core settings, mappings, and lazy.nvim plugin declarations.
- `after/plugin/` contains configuration loaded after each plugin.

## Notes

- The configuration enables local `.nvim.lua`, `.nvimrc`, and `.exrc` files.
  Review and trust local config files before allowing them to run.
- Plugin configuration does not install external programs such as language
  servers, compilers, or debug adapters.
- When migrating from Packer, remove its generated
  `plugin/packer_compiled.lua` and old Packer-managed plugin checkouts to avoid
  loading plugins from both managers.
