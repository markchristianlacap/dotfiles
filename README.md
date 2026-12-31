# Dotfiles

Personal macOS and Linux configurations, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Configurations

| Scope | Included |
| --- | --- |
| macOS | OmniWM settings, keybindings, shell, Ghostty, and themes |
| Linux | MangoWC, Monstar, Dunst, and a Zsh login hook for MangoWC on the first virtual terminal |
| Shared | Zsh, Neovim, and tmux |
| Scripts | `powermenu.sh` and `remmina.sh` in `.scripts/` |

Neovim includes LSP, completion, formatting, Treesitter, and the Kanagawa colorscheme. Kanagawa is the shared color system: OmniWM and Ghostty use Dragon in dark mode and Lotus in light mode, while MangoWC, Mangobar, and Dunst use Dragon. Monstar switches between Kanagawa and Rose Pine Dawn based on the desktop light/dark preference. Neovim maps dark/light mode to Dragon/Lotus, and tmux uses Ukiyo's Kanagawa theme family.

### Kanagawa variants

| Variant | Use |
| --- | --- |
| Dragon | Default dark palette; selected by OmniWM and tmux. |
| Wave | Alternate dark palette. |
| Lotus | Light palette; selected automatically for light mode. |

The semantic status colors are contrast-adjusted where needed while retaining Kanagawa's hue and character.

- **OmniWM:** `kanagawa` selects Dragon in dark mode and Lotus in light mode. Use `omniwmctl shell theme kanagawa-wave` or `omniwmctl shell theme kanagawa-lotus` to select the other variants.
- **Neovim:** dark mode uses Dragon and light mode uses Lotus. Use `:colorscheme kanagawa-wave`, `:colorscheme kanagawa-dragon`, or `:colorscheme kanagawa-lotus` to preview/select a variant.
- **tmux:** Ukiyo's theme menu is on `prefix + T`; choose Kanagawa and then Wave, Dragon, or Lotus. Run `prefix + I` after updating to install the Ukiyo TPM plugin.
- **Ghostty (macOS):** uses its built-in Dragon/Lotus light-dark pair. Change the dark theme name to `Kanagawa Wave` in `config.ghostty` to use Wave instead; OmniWM's separate Ghostty theme writer is disabled to avoid conflicting selections.
- **Monstar (Linux/Wayland):** switches between Kanagawa and Rose Pine Dawn based on desktop preference. Its config is in `.config/monstar/config`; Monstar does not support macOS or Ghostty's SSH shell-integration features.

## Install

Install GNU Stow, clone the repository, and stow the configuration from its root:

```sh
git clone https://github.com/markchristianlacap/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow .
```

Stow creates symlinks in your home directory. Back up or move conflicting files before installing. Review the shell configuration and scripts before use; some paths and commands are specific to this setup.
