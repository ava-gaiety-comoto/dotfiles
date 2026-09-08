#!/bin/sh

echo ---: Uninstall Old Neovim:---
sudo apt remove neovim -y

echo ---: Add Neovim Mirror :---
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb-free.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb-free.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb-free.griffo.io.gpg] https://deb-free.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb-free.griffo.io.list > /dev/null
sudo apt update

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
