default:
    @just --list

install:
    brew bundle install

check:
    ./link.sh --check

link:
    ./link.sh
