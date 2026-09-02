#!/bin/sh

# Prepare to install dependencies
sudo apt install -y extrepo
sudo extrepo enable mise
sudo apt update -y
sudo apt install zoxide bat mise -y

# Upgrade FZF
# sudo apt remove fzf -y
# git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
# bash ~/.fzf/install --all

# chmod +x ./mise-tasks/*
mise trust
# mise install
ln -sf "$(pwd)/.gitconfig" ~/.gitconfig
# ln -sf "$(pwd)/nvim" ~/.config/nvim
ln -sf "$(pwd)/.zshrc" ~/.zshrc
# ln -sf "$(pwd)/.cheat" ~/.cheat
