# dotfiles

My macOS shell, terminal, and editor settings. Each package mirrors the paths
under `$HOME` so GNU Stow can link its files into place.

From the repository root on macOS with Homebrew:

```sh
brew bundle install
just check  # Preview changes
just link   # Create symlinks with GNU Stow
```

To select packages, run `just check zsh` or `just link zsh nvim`.
