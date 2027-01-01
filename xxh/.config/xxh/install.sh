#!/bin/sh

set -eu

source="xxh-plugin-prerun-neovim+path+~/.config/xxh"
xxh +RI "$source"
printf 'Installed the xxh Neovim package. Connect with: xxh <host>\n'
