# Dotfiles

Personal macOS and Linux configurations, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Configurations

| Scope | Included |
| --- | --- |
| macOS | OmniWM settings, keybindings, shell, and themes |
| Linux | Dunst and a Zsh login hook for MangoWC on the first virtual terminal |
| Shared | Zsh, Ghostty, Neovim, and tmux |
| Scripts | `powermenu.sh` and `remmina.sh` in `.scripts/` |

Neovim includes LSP, completion, formatting, Treesitter, and the Kanagawa colorscheme. Tmux uses the Kanagawa Dragon theme and TPM-managed plugins.

## Install

Install GNU Stow, clone the repository, and stow the configuration from its root:

```sh
git clone https://github.com/markchristianlacap/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow .
```

Stow creates symlinks in your home directory. Back up or move conflicting files before installing. Review the shell configuration and scripts before use; some paths and commands are specific to this setup.
