# Dotfiles

Personal development environment shared between Linux and macOS.

This repository is organized for [GNU Stow](https://www.gnu.org/software/stow/). Each top-level directory is a package that maps files into `$HOME`.

## Packages

| Package | Target | Notes |
| --- | --- | --- |
| `kitty` | `~/.config/kitty` | Kitty terminal config, themes, tabs, windows, and portable shortcuts. |
| `nvim` | `~/.config/nvim` | LazyVim-based Neovim config with Laravel tooling. |
| `zsh` | `~/.zshrc`, `~/.starship.toml` | Shell aliases, prompt, NVM, and terminal helpers. |
| `i3` | `~/.config/i3`, `~/.config/polybar`, `~/.config/rofi` | i3 window manager config with Polybar and a themed Rofi launcher. |

## Install Stow

Linux:

```sh
sudo apt install stow
```

macOS:

```sh
brew install stow
```

## Apply Configs

Run from this repository:

```sh
stow --target="$HOME" kitty
stow --target="$HOME" nvim
stow --target="$HOME" zsh
stow --target="$HOME" i3
```

If a file already exists in `$HOME`, back it up before running `stow`.

## Kitty Shortcuts

Tabs:

```text
ctrl+shift+t       new tab in current directory
ctrl+shift+right   next tab
ctrl+shift+left    previous tab
ctrl+shift+.       move tab forward
ctrl+shift+,       move tab backward
ctrl+shift+alt+t   rename tab
ctrl+shift+q       close tab
ctrl+shift+p       select tab
ctrl+shift+1..9    jump to tab number
```

Windows inside a tab:

```text
ctrl+shift+enter   new window in current directory
ctrl+shift+]       next window
ctrl+shift+[       previous window
ctrl+shift+w       close window
ctrl+shift+l       next layout
```

Reload Kitty from inside Kitty:

```sh
kill -SIGUSR1 "$KITTY_PID"
```


## Polybar — Catppuccin Mocha

A barra usa a paleta oficial de [Catppuccin para Polybar](https://github.com/catppuccin/polybar),
vendorizada em `i3/.config/polybar/mocha.ini` na revisão `20054f39d3b77bd1afc765981a42c3467bf91204`.
A licença MIT original está em `i3/.config/polybar/LICENSE.catppuccin`.
O arquivo de cores é importado pelo `config.ini`; não exige dependências adicionais.
A fonte é Lilex Nerd Font Mono, incluindo os ícones de disco, rede e áudio.

As barras ficam na parte inferior, com 30 px (incluindo a borda), fundo opaco
Mocha Mantle e destaque Sapphire para o workspace ativo.

| Monitor | Esquerda | Centro | Direita |
| --- | --- | --- | --- |
| Principal | Workspaces e modo do i3 | Título de até 36 caracteres | Espaço livre, rede, volume, data/hora e bandeja |
| Secundário | Workspaces e modo do i3 | Vazio | Data/hora |

A rede mostra o SSID com até 18 caracteres, “Cabo” para conexão por rota
ou “Sem rede” quando indisponível. O volume silenciado mostra “Mudo”.
A data e a hora seguem `dd/mm HH:MM`. Os workspaces continuam clicáveis.
A bandeja usa o módulo `internal/tray`, disponível a partir da Polybar 3.7.

Depois de aplicar os links com `stow --target="$HOME" i3`, recarregue somente as barras:

```sh
~/.config/polybar/launch.sh
```

O script encerra as instâncias anteriores e abre uma barra por monitor conectado,
com a bandeja apenas no principal. Não é necessário reiniciar o i3.
