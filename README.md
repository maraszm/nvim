# Neovim Custom

**A portable, modular Neovim configuration for Android, Linux and Windows.**

A personal development environment built around Neovim, Lua and lazy.nvim. Designed to provide a consistent editing experience across multiple operating systems while keeping platform-specific dependencies separate.

## ✨ Features

- **Portable configuration** – shared Lua configuration across platforms.
- **Plugin management** – lazy.nvim.
- **Syntax highlighting** – Tree-sitter.
- **LSP support** – native Neovim LSP configuration.
- **Code completion** – nvim-cmp and LuaSnip.
- **Fuzzy finding** – Telescope.
- **File management** – Oil.nvim.
- **Git integration** – Gitsigns and Fugitive.
- **Multi-cursor editing** – vim-visual-multi.
- **Code formatting** – external formatters and LSP.
- **Markdown rendering** – render-markdown.nvim.
- **UI customization** – Catppuccin Mocha and Lualine.

## 🖥️ Supported platforms

| Platform | Status |
|---|---|
| Android (Termux) | Working |
| Linux | In progress |
| Windows | Planned |

## 📦 Requirements

Core requirements:

- Neovim 0.10+
- Git
- A C compiler (for native extensions and parsers)
-Node.js (for selected LSP servers and tools)

Optional development tools:

- ripgrep
- fd
- jq
- shfmt
- Prettier
- Tree-sitter CLI

Additional language servers and formatters can be installed independently on each platform.

## 🚀 Installation

Clone the repository into a separate Neovim configuration directory:

```bash
git clone https://github.com/YOUR_USERNAME/nvim-custom.git \
    ~/.config/nvim-custom
```

Start Neovim:

```bash
NVIM_APPNAME=nvim-custom nvim
```

On first launch, lazy.nvim bootstraps itself and installs the configured plugins.

### Windows (PowerShell)

```powershell
git clone https://github.com/YOUR_USERNAME/nvim-custom.git `
    "$env:LOCALAPPDATA\nvim-custom"

$env:NVIM_APPNAME = "nvim-custom"
nvim
```

## 📁 Structure

```text
nvim-custom/
├── init.lua
└── lua/
    ├── config/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   └── lazy.lua
    └── plugins/
        ├── completion.lua
        ├── git.lua
        ├── lsp.lua
        ├── markdown.lua
        ├── multicursor.lua
        ├── oil.lua
        ├── telescope.lua
        ├── treesitter.lua
        └── ui.lua
```

## ⌨️ Keymaps

Leader key: `Space`

| Shortcut | Description |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Find buffers |
| `<leader>gg` | Git interface |
| `<leader>m` | Multi-cursor / regex search |
| `<leader>f` | Format buffer |
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<leader>sv` | Vertical split |
| `<leader>sh` | Horizontal split |
| `<leader>se` | Equalize split sizes |
| `<leader>sx` | Close split |

Some mappings depend on the corresponding plugin being installed.

## 🔧 Design principles

1. **Portability first** – avoid hardcoded platform-specific paths.
2. **No Mason dependency** – language servers and tools are installed using native package managers or standalone installers.
3. **Native LSP** – use Neovim's built-in `vim.lsp` API.
4. **Modularity** – keep plugin configurations in separate Lua files.
5. **Isolation** – preserve the default Neovim configuration.
6. **Reproducibility** – track plugin versions with `lazy-lock.json`.

## 🔄 Updating

Update the configuration:

```bash
git pull
```

Update plugins inside Neovim:

```vim
:Lazy sync
```

Commit local configuration changes:

```bash
git add .
git commit -m "Update configuration"
git push
```

## 🗺️ Roadmap

- [x] Core configuration
- [x] Plugin manager
- [x] Catppuccin theme
- [x] Tree-sitter
- [x] Bash LSP
- [x] Multi-cursor
- [x] Basic formatting
- [ ] Expand language server support
- [ ] Complete Windows support
- [ ] Complete Linux support
- [ ] Platform-specific installation scripts
- [ ] Automated setup and dependency checks

## 📄 License

Personal configuration. License: to be determined.
