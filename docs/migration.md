# macOS consolidation and rollback

The active repository is ArturFonsecaDev/dotfiles. The old macos-dotfiles repository
is retired. Linux-only i3/Polybar/Rofi configuration remains unchanged.

## Applying packages

Install GNU Stow, Kitty, Lilex Nerd Font, Neovim, Starship, Oh My Zsh and the shell
plugins used by `.zshrc`. On macOS, install Starship using `brew install starship`
and Lilex using `brew install --cask font-lilex` if needed. On Linux, use your
package manager. Apply from the repository root, explicitly targeting your home:

```sh
stow --simulate --verbose --target="$HOME" kitty nvim zsh
stow --target="$HOME" kitty nvim zsh
```

Back up existing files and remove conflicting links before applying. Do not use
`--adopt`: it can replace package sources with old home-directory files. On Linux,
apply `i3` separately if desired; never apply `i3` on macOS. Do not Stow `archive`.
Zsh explicitly uses `~/.starship.toml`; old `~/.config/starship.toml` is not active.

## Kitty

Linux uses Ctrl+Shift for terminal app actions; macOS uses Command. Shell and
Neovim Control shortcuts remain unchanged. On macOS Command+Q quits, Command+N
opens a new OS window, Command+W closes a pane, Command+Shift+W closes a tab,
and Command+D / Command+Shift+D create vertical/horizontal splits.
New tabs and panes inherit the current directory. Font: Lilex 11; prompt: the
minimal shared Starship configuration. Linux shortcuts remain listed in README.

## Pint per project

Laravel's existing Docker environment remains unchanged. Pint selects:

1. `NVIM_PINT_BIN`, if set to an executable path;
2. the project's executable `vendor/bin/pint`;
3. `docker compose exec -T php vendor/bin/pint`.

There is no automatic `dpint` selection. Variables for other tools are not added
in this migration: Laravel PHP/Composer/npm/yarn keep their existing Docker mapping.
An invalid explicit Pint path reports an error instead of falling back.
Relative paths are resolved against the closest composer.json/pint.json/.pint.json
ancestor, with the current directory used when none exists. The process runs from
that root and receives the file path relative to it.

Example project script `tools/pint` (make executable with `chmod +x tools/pint`):

```sh
#!/bin/sh
exec docker compose exec -T app vendor/bin/pint "$@"
```

Open the project with:

```sh
NVIM_PINT_BIN=tools/pint nvim .
```

The variable contains one executable path, not a command string. Scripts can also
wrap local tools. The wrapper handles different container roots if necessary;
containers must already be running. Variables are inherited at startup: use
separate Neovim instances for projects with different environments. No project
scripts are sourced automatically, and no direnv dependency is required.

## Rollback

The backup path is recorded in `~/dotfiles-backups/latest`. That directory contains
the complete old repository including uncommitted files, original symlink targets,
Übersicht widgets/settings, LaunchAgents, Brewfile and exported Dock/global preferences.
The original `~/dotfiles` directory is retained.

First simulate removal of new links using `stow --simulate --delete --target="$HOME"
kitty nvim zsh`, then remove those links and restore original targets from `links.json`.
Restore Kitty theme links from the retained old package using Stow. Restore the
old Brewfile and any backed-up settings as needed. Reinstall AeroSpace/skhd and
Übersicht only if returning to tiling, then restore their startup entries explicitly.
Dock autohide and menu-bar visibility can be restored from the backed-up preferences;
avoid importing all global preferences unless you want to restore them all.

## Validation

```sh
zsh -n zsh/.zshrc
nvim --headless -u NONE -l tests/pint.lua
```

Also check Kitty configuration parsing, a new Zsh session, and normal Neovim startup.
Test actual Docker formatting in a compatible running project before relying on it.
Linux keyboard behavior needs validation on Linux. No remote Linux machine is changed.
