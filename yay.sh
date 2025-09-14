#!/bin/bash

# Update the package database and install necessary packages
sudo pacman -Syu --needed git base-devel

# Clone the Yay repository
git clone https://aur.archlinux.org/yay.git

# Change to the Yay directory
cd yay

# Build and install Yay
makepkg -si --noconfirm

# Clean up by removing the Yay directory
cd ..
rm -rf yay

echo "Yay has been installed successfully!"
