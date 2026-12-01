# Repository conventions

- Manage active dotfiles through GNU Stow symlinks to this repository; edit the package sources rather than maintaining separate copies in the home directory.
- Apply packages from the repository root with `stow --target="$HOME" <package>`.
- Compare existing files and preserve a backup before replacing them with Stow symlinks.
- Commit changes separately by scope (for example `zsh`, `kitty`, `nvim`, and `docs`); stage explicit paths so unrelated changes stay separate.
- Validate the affected configuration and simulate Stow before applying changes.
