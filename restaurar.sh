#!/bin/bash
echo "Restaurando dotfiles..."

cp -r ~/dotfiles/fish ~/.config/
cp -r ~/dotfiles/btop ~/.config/
cp -r ~/dotfiles/fastfetch ~/.config/
cp -r ~/dotfiles/Kvantum ~/.config/
cp ~/dotfiles/konsolerc ~/.config/
cp ~/dotfiles/starship.toml ~/.config/
cp ~/dotfiles/kdeglobals ~/.config/
cp ~/dotfiles/kwinrc ~/.config/
cp ~/dotfiles/plasmarc ~/.config/

echo "Pronto! Reinicie o sistema."
