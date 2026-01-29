#!/bin/bash

# --- Helper Functions (could be sourced from a common script) ---
log_info() {
    echo -e "\e[32mINFO:\e[0m $1"
}

log_error() {
    echo -e "\e[31mERROR:\e[0m $1"
    exit 1
}

# --- Zsh Setup ---
log_info "Setting up Zsh..."

# 1. Check if Zsh is already installed
if command -v zsh &> /dev/null; then
    log_info "Zsh is already installed."
else
    log_info "Zsh not found. Installing..."
    # 2. Install Zsh using the appropriate package manager
    if command -v apt-get &> /dev/null; then
        sudo apt-get update && sudo apt-get install -y zsh
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y zsh
    elif command -v yum &> /dev/null; then
        sudo yum install -y zsh
    elif command -v pacman &> /dev/null; then
        sudo pacman -S --noconfirm zsh
    elif command -v brew &> /dev/null; then
        brew install zsh
    else
        log_error "No supported package manager (apt-get, dnf, yum, pacman, brew) found. Please install Zsh manually."
    fi
fi

# 3. Set Zsh as the default shell
if [ "$SHELL" != "$(which zsh)" ]; then
    log_info "Setting Zsh as the default shell..."
    # The following command may require user's password
    chsh -s "$(which zsh)" || log_error "Failed to set Zsh as default shell. Please do it manually."
    log_info "Zsh has been set as the default shell. You may need to log out and log back in for the change to take effect."
else
    log_info "Zsh is already the default shell."
fi

log_info "Zsh setup complete."
