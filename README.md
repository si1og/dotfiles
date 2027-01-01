# dotfiles

Each package mirrors the paths under `$HOME`. The repository can live anywhere.
The links use absolute paths, so keep the checkout in place after installation.

## Setup

On a new Mac with Homebrew, run these commands from the repository root:

```sh
brew bundle install
./link.sh --check
./link.sh
```

The check prints pending links and reports conflicts. Move conflicting files to
a backup before installing. The installer checks all requested paths before
creating links and skips links already pointing here. To install a subset, run
`./link.sh nvim xxh`. The equivalent just recipes are `just install`, `just check`
and `just link`.

| Package | Linked paths under home |
| --- | --- |
| [nvim](nvim/.config/nvim/README.md) | Files and subdirectories inside `.config/nvim/` |
| [xxh](xxh/.config/xxh/README.md) | `.config/xxh` |
| zsh | `.zprofile`, `.zshrc` |
| fish | `.config/fish/config.fish` |
| rex | `.config/rex/init.lua`, `.config/rex/themes/rust-and-brown` |
| starship | `.config/starship.toml` |
| zed | `.config/zed/keymap.json`, `.config/zed/tasks.json` |

Git, Codex and macOS directories are reserved for future settings. Zed SSH
connections in settings.json, shell histories and generated files stay local.

## Remote Neovim

The workflow builds from `nvim/.config/nvim` and archives only that subtree.
The active xxh installer still uses the published plugin from `si1og/xxh-config`
and the rolling release from `si1og/neovim-config`. To switch distribution later,
publish the plugin subtree as a branch with build.sh at its root, then update
the plugin URLs in config.xxhc and install.sh and the release URL in build.sh.
