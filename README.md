# nvim

Personal Neovim configuration, written in Lua.

## Requirements

- Neovim 0.8.0 or newer
- Git
- Internet access for the initial plugin installation

Some optional features also need external tools. For example, LSP servers are
installed through Mason, while CMake, Python debugging, and C++ debugging need
their respective command-line tools and debug adapters.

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
