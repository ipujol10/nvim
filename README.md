# nvim

Personal Neovim configuration, written in Lua.

## Requirements

- Neovim 0.8.0 or newer
- Git
- [packer.nvim](https://github.com/wbthomason/packer.nvim) for plugin management

Some optional features also need external tools. For example, LSP servers are
installed through Mason, while CMake, Python debugging, and C++ debugging need
their respective command-line tools and debug adapters.

## Fresh installation

1. Clone this repository to Neovim's configuration directory:

   ```sh
   git clone https://github.com/ipujol10/nvim.git ~/.config/nvim
   ```

2. Install packer.nvim in Neovim's start package directory:

   ```sh
   mkdir -p ~/.local/share/nvim/site/pack/packer/start
   git clone --depth 1 https://github.com/wbthomason/packer.nvim \
     ~/.local/share/nvim/site/pack/packer/start/packer.nvim
   ```

3. Start Neovim and install the configured plugins:

   ```vim
   :PackerSync
   ```

4. Restart Neovim after Packer finishes. On the first launch, unavailable
   plugins are skipped so you can run `:PackerSync` without startup errors.

To update plugins later, run `:PackerSync` again.

## Configuration layout

- `init.lua` loads `lua/inaki/init.lua`.
- `lua/inaki/` contains core settings, mappings, and Packer plugin declarations.
- `after/plugin/` contains configuration loaded after each plugin.

## Notes

- The configuration enables local `.nvim.lua`, `.nvimrc`, and `.exrc` files.
  Review and trust local config files before allowing them to run.
- Plugin configuration does not install external programs such as language
  servers, compilers, or debug adapters.
