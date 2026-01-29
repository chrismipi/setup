#!/bin/bash

# --- Helper Functions ---
log_info() {
    echo -e "\e[32mINFO:\e[0m $1"
}

log_warn() {
    echo -e "\e[33mWARN:\e[0m $1"
}

log_error() {
    echo -e "\e[31mERROR:\e[0m $1"
    exit 1
}

# --- Vim Setup ---
log_info "Setting up Vim..."

# 1. Check if Vim is installed
if command -v vim &> /dev/null; then
    log_info "Vim is already installed."
else
    log_info "Vim not found. Installing..."
    # 2. Install Vim using the appropriate package manager
    if command -v apt-get &> /dev/null; then
        sudo apt-get update && sudo apt-get install -y vim
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y vim
    elif command -v yum &> /dev/null; then
        sudo yum install -y vim
    elif command -v pacman &> /dev/null; then
        sudo pacman -S --noconfirm vim
    elif command -v brew &> /dev/null; then
        brew install vim
    else
        log_error "No supported package manager (apt-get, dnf, yum, pacman, brew) found. Please install Vim manually."
    fi
fi

# Determine the dotfiles directory (assuming this script is run from within it or knows its location)
# This assumes the main install.sh script `cd`s into the dotfiles repo.
DOTFILES_DIR=$(pwd)

# 3. Create symbolic links for .vimrc and .vim directory
log_info "Creating symbolic links for Vim configuration..."

# .vimrc
if [ -f "$DOTFILES_DIR/.vimrc" ]; then
    if [ -f "$HOME/.vimrc" ] && [ ! -L "$HOME/.vimrc" ]; then
        log_warn "Existing ~/.vimrc found (not a symlink). Backing it up to ~/.vimrc.bak"
        mv "$HOME/.vimrc" "$HOME/.vimrc.bak"
    fi
    ln -sf "$DOTFILES_DIR/.vimrc" "$HOME/.vimrc"
    log_info "Symlinked $DOTFILES_DIR/.vimrc to ~/.vimrc"
else
    log_warn "No .vimrc found in dotfiles repository at $DOTFILES_DIR/.vimrc. Skipping symlink."
fi

# .vim directory (for plugins, etc.)
if [ -d "$DOTFILES_DIR/.vim" ]; then
    if [ -d "$HOME/.vim" ] && [ ! -L "$HOME/.vim" ]; then
        log_warn "Existing ~/.vim directory found (not a symlink). Backing it up to ~/.vim.bak"
        mv "$HOME/.vim" "$HOME/.vim.bak"
    fi
    ln -sf "$DOTFILES_DIR/.vim" "$HOME/.vim"
    log_info "Symlinked $DOTFILES_DIR/.vim to ~/.vim"
else
    log_warn "No .vim directory found in dotfiles repository at $DOTFILES_DIR/.vim. Skipping symlink."
fi

log_info "Vim setup complete."
log_info "Remember to install a Vim plugin manager (e.g., Vim-plug) and run :PlugInstall inside Vim."
