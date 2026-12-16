#!/bin/sh

echo ---: Uninstall Old Neovim:---
sudo apt remove neovim -y

echo ---: Add Neovim Mirror :---
sudo apt install software-properties-common
sudo add-apt-repository ppa:neovim-ppa/unstable
sudo apt update -y

echo ---: Install Dependencies :---
sudo apt install -y extrepo
sudo extrepo enable mise
sudo apt update -y
sudo apt install libfuse2 zoxide bat mise neovim-treesitter neovim -y
sudo apt autoremove -y

echo ---: Trust Mise :---
mise trust

echo ---: Symlink Dotfiles :---
ln -sfr .gitconfig /home/vscode/.gitconfig && echo .gitconfig
ln -sfr .zshrc /home/vscode/.zshrc && echo .zshrc
ln -sfr ./nvim /home/vscode/.config/nvim
# ln -sf "$(pwd)/.cheat" ~/.cheat
