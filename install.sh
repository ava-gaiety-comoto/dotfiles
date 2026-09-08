#!/bin/sh

echo ---: Install Dependencies :---
sudo apt install -y extrepo
sudo extrepo enable mise
sudo apt update -y
sudo apt install zoxide bat mise -y

echo ---: Trust Mise :---
mise trust

echo ---: Symlink Dotfiles :---
ln -sfr .gitconfig /home/vscode/.gitconfig && echo .gitconfig
ln -sfr .zshrc /home/vscode/.zshrc && echo .zshrc
# ln -sf "$(pwd)/nvim" ~/.config/nvim
# ln -sf "$(pwd)/.cheat" ~/.cheat
