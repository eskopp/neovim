# Neovim

A small, keyboard-focused Neovim setup, companion to [eskopp/dotfiles](https://github.com/eskopp/dotfiles).

It uses the Tokyo Night theme, vim-airline, Telescope, and Neo-tree with automatic preview on the right.

## Screenshots

### Normal editing view

![Neovim](nvim.jpg)

### File finder with preview

![Neovim Finder](nvimfinder.jpg)

## Features

- **Tokyo Night** (night style) colorscheme
- **vim-airline** with a vendored Nord status line and powerline separators
- **Neo-tree** as a file finder on the left
- automatic **preview pane on the right** while navigating in Neo-tree
- **Telescope** for file search and live grep
- hidden files enabled in file search
- Nerd Font based terminal setup for proper symbols
- simple Lua config layout
- Claude Code integration in a native Neovim terminal

## Layout

```text
install.sh
tests/
nvim/.config/nvim/
├── autoload/airline/themes/nord.vim
├── init.lua
├── lazy-lock.json
└── lua/
    ├── config/    keymaps, lazy, options
    └── plugins/   claudecode, colorschemes, git, telescope, ui
```

## Theme

The colorscheme is `folke/tokyonight.nvim`, set in `init.lua`. The status line
still uses the Nord airline theme that is vendored in `autoload/`.

## Plugins

The setup is intentionally small.

### Core plugin manager

- `folke/lazy.nvim`

### Search

- `nvim-telescope/telescope.nvim`
- `nvim-lua/plenary.nvim`

### UI

- `folke/tokyonight.nvim`
- `vim-airline/vim-airline`
- `vim-airline/vim-airline-themes`
- `nvim-neo-tree/neo-tree.nvim`
- `nvim-tree/nvim-web-devicons`
- `MunifTanjim/nui.nvim`

## Keybindings

### General

- `Space` is the leader key
- `Ctrl+s` saves the current file
- `Space q` quits the current window
- `Esc` clears search highlighting

### File finder

- `Space e` opens Neo-tree with preview
- `j` / `k` moves through the file list
- arrow keys also work for navigation
- `l` or right arrow toggles a folder
- `h` or left arrow closes a folder
- `Backspace` goes to the parent directory
- `P` toggles preview
- `Esc` reverts preview
- `q` closes the Neo-tree window
- `H` toggles hidden files
- `R` refreshes the tree

## Telescope

- `Space f f` find files
- `Space f g` live grep
- `Space f b` list buffers
- `Space f h` help tags
- `Space f r` find files from repository root
- `Space g r` live grep from repository root
- `Space f .` find files from current directory
- `Space g .` live grep from current directory
- `Space f ~` find files from home directory
- `Space g ~` live grep from home directory
- `Space f /` find files from filesystem root
- `Space g /` live grep from filesystem root

## File finder behavior

The Neo-tree setup is used as a **finder + preview** panel, not as a full editing surface.

That means:

- the tree stays on the left
- the preview opens on the right
- moving through files updates the preview
- common direct-open mappings were disabled so the tree behaves more like a browser

## Requirements

Arch Linux with these packages: `neovim`, `git`, `curl`, `stow`, `ripgrep` and
`ttf-firacode-nerd` (the status line symbols need a Nerd Font).

## Installation

From the repository root:

```bash
bash install.sh
nvim --headless "+Lazy! restore" +qa
```

`install.sh` links `~/.config/nvim` to this repository. It does not install
packages. An existing config is moved to a unique folder in `~/.dotfiles-backup/`.

## Git Integration

This setup includes Git support directly inside Neovim.

### Plugins

- `gitsigns.nvim` for inline Git hunks, blame, and diff actions
- `neogit` for a Git interface inside Neovim
- `diffview.nvim` as an additional dependency for Git diffs
- `plenary.nvim` as a required dependency for Neogit

### Keybinds

#### Gitsigns

    ]h            go to next hunk
    [h            go to previous hunk
    <leader>hs    stage hunk
    <leader>hr    reset hunk
    <leader>hp    preview hunk
    <leader>hb    blame current line
    <leader>hd    diff current file
    <leader>tb    toggle current line blame

#### Neogit

    <leader>gg    open Neogit

## Claude Code

The [claudecode.nvim](https://github.com/coder/claudecode.nvim) plugin connects
the Claude Code CLI to Neovim using its IDE protocol. It uses Neovim's
built-in terminal on the right, without requiring another terminal emulator or
an additional terminal plugin.

Install the [Claude Code CLI](https://code.claude.com/docs/en/setup) separately
and make sure `claude --version` works from your shell. Sign in using Claude
Code if required. The integration uses your existing CLI configuration and
account; no API key is stored in this repository.

After updating this configuration, start Neovim
and run `:Lazy restore` to use the committed plugin versions.

| Shortcut | Action |
| --- | --- |
| `Space a c` | Toggle Claude |
| `Space a f` | Focus Claude |
| `Space a r` | Resume a previous session |
| `Space a m` | Select a model |
| `Space a b` | Add the current file to Claude |
| `Space a s` (visual mode) | Send the selected code to Claude |
| `Space a s` (Neo-tree) | Add the selected file to Claude |
| `Space a a` | Accept the proposed diff |
| `Space a d` | Reject the proposed diff |

Run Neovim from the project directory, open Claude with `:ClaudeCode` and use
`:ClaudeCodeStatus` to check the connection. The integration loads on first
use; ordinary editing does not require the Claude executable to be installed.
