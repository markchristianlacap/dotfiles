# Dotfiles

Personal Linux configurations, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Configurations

| Scope | Included |
| --- | --- |
| Linux | Monstar, Dunst, Rofi, and an optional Zsh login hook for MangoWC on the first virtual terminal |
| Shared | Zsh, Neovim, and tmux |
| Scripts | `powermenu.sh` and `remmina.sh` in `.scripts/` |

Neovim includes LSP, completion, formatting, Treesitter, and the Kanagawa colorscheme. Neovim maps dark/light mode to Dragon/Lotus, Rofi and Dunst use Dragon, and tmux uses Ukiyo's Kanagawa theme family. Monstar switches between Kanagawa and Rose Pine Dawn based on the desktop light/dark preference.

### Kanagawa variants

| Variant | Use |
| --- | --- |
| Dragon | Default dark palette; selected by Neovim and tmux. |
| Wave | Alternate dark palette. |
| Lotus | Light palette; selected automatically for light mode. |

The semantic status colors are contrast-adjusted where needed while retaining Kanagawa's hue and character.

- **Neovim:** dark mode uses Dragon and light mode uses Lotus. Use `:colorscheme kanagawa-wave`, `:colorscheme kanagawa-dragon`, or `:colorscheme kanagawa-lotus` to preview/select a variant.
- **tmux:** Ukiyo's theme menu is on `prefix + T`; choose Kanagawa and then Wave, Dragon, or Lotus. Run `prefix + I` after updating to install the Ukiyo TPM plugin.
- **Monstar (Linux/Wayland):** switches between Kanagawa and Rose Pine Dawn based on desktop preference. Its config is in `.config/monstar/config`.

## Install

Install GNU Stow, clone the repository, and stow the configuration from its root:

```sh
git clone https://github.com/markchristianlacap/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow .
```

Stow creates symlinks in your home directory. Back up or move conflicting files before installing. Review the shell configuration and scripts before use; some paths and commands are specific to this setup.
