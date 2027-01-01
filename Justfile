set positional-arguments

packages := "nvim rex starship xxh zed zsh"

default:
    @just --list

install:
    brew bundle install

check *pkgs=packages:
    @stow -nv -t "$HOME" $@

link *pkgs=packages:
    # keep these directories writable for local files and the neovim workspace
    @mkdir -p  "$HOME/.config/nvim" "$HOME/.config/rex/themes" "$HOME/.config/zed"
    @stow -v -t "$HOME" $@
