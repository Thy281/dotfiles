#!/bin/bash

# --- Dotfiles Automated Installer ---
# This script uses GNU Stow to symlink configurations to the home directory.

# Colors for better output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Starting dotfiles installation...${NC}"

# 1. Check if GNU Stow is installed
if ! command -v stow &> /dev/null
then
    echo "GNU Stow is not installed. Installing it now..."
    sudo pacman -S --noconfirm stow
fi

# 2. List of folders to stow
# Add the names of your folders here (e.g., "hypr", "waybar", "kitty")
modules=("hypr" "waybar" "kitty" "nvim")

# 3. Loop through modules and stow them
for module in "${modules[@]}"
do
    if [ -d "$module" ]; then
        echo -e "Stowing: ${GREEN}$module${NC}"
        # -D unstows first to avoid conflicts, -R restows
        stow -R "$module"
    else
        echo -e "Warning: Folder ${BLUE}$module${NC} not found. Skipping..."
    fi
done

echo -e "${GREEN}Installation complete! Your Arch/Hyprland setup is ready.${NC}"
