set positional-arguments

packages := "fish nvim rex starship xxh zed zsh"

default:
    @just --list

install:
    brew bundle install

check *pkgs=packages:
    @stow -nv -t "$HOME" $@

link *pkgs=packages:
    # Keep these directories writable for local files and the Neovim workspace.
    @mkdir -p "$HOME/.config/fish" "$HOME/.config/nvim" "$HOME/.config/rex/themes" "$HOME/.config/zed"
    @stow -v -t "$HOME" $@
