# Dotfiles

Personal configuration files for macOS and Linux, managed with GNU Stow.

## What's included

- **macOS:** OmniWM configuration and keybindings.
- **Linux:** Dunst configuration and a Zsh login hook that starts MangoWC on the first virtual terminal.
- **Shared:** Zsh, Ghostty, Neovim, and tmux configurations.
- **Scripts:** `powermenu.sh` and `remmina.sh` in `.scripts/`.

Neovim is configured with LSP, completion, Treesitter, and the Kanagawa colorscheme. The tmux configuration uses the Kanagawa Dragon theme.

## Install

Install [GNU Stow](https://www.gnu.org/software/stow/) and clone this repository, then run Stow from the repository root:

```sh
git clone https://github.com/markchristianlacap/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow .
```

Stow creates symlinks in your home directory. Back up or move any existing files that conflict before running it. Review the shell configuration and scripts before use; some paths and commands may be specific to this setup.
