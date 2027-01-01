#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname "$0")" && pwd -P)
check=0
if [ "${1:-}" = --check ]; then
  check=1
  shift
fi
if [ "$#" -eq 0 ]; then
  set -- nvim xxh zsh fish rex starship zed
fi

link() {
  src="$root/$package/$1"
  dest="$HOME/$1"
  if [ ! -e "$src" ]; then
    echo "Missing source: $src" >&2
    exit 1
  fi
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    echo "Conflict: $dest" >&2
    conflicts=1
    return
  fi
  if [ "$mode" = check ]; then
    echo "$dest -> $src"
  else
    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
  fi
}

conflicts=0
for mode in check install; do
  for package in "$@"; do
    case "$package" in
      nvim)
        for item in .gitignore .stylua.toml README.md haskell init.lua lsp lua scripts lazy-lock.json; do
          if [ "$item" = lazy-lock.json ] && [ ! -e "$root/nvim/.config/nvim/$item" ]; then
            continue
          fi
          link ".config/nvim/$item"
        done
        ;;
      xxh) link .config/xxh ;;
      zsh)
        link .zprofile
        link .zshrc
        ;;
      fish) link .config/fish/config.fish ;;
      rex)
        link .config/rex/init.lua
        link .config/rex/themes/rust-and-brown
        ;;
      starship) link .config/starship.toml ;;
      zed)
        link .config/zed/keymap.json
        link .config/zed/tasks.json
        ;;
      *) echo "Unknown package: $package" >&2; exit 1 ;;
    esac
  done
  if [ "$conflicts" -ne 0 ]; then exit 1; fi
  if [ "$check" -eq 1 ]; then exit 0; fi
done
