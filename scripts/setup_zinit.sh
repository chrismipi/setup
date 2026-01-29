#!/bin/bash

# --- Helper Functions ---
log_info() {
    echo -e "\e[32mINFO:\e[0m $1"
}

# --- Zinit Setup ---
log_info "Setting up Zinit..."

# 1. Define Zinit installation directory
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# 2. Check if Zinit is already installed
if [ -d "$ZINIT_HOME" ]; then
    log_info "Zinit is already installed."
else
    log_info "Zinit not found. Installing..."
    # 3. Install Zinit
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# 4. Add Zinit to .zshrc if not already present
ZINIT_LOADER_SNIPPET='source "${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git/zinit.zsh"'
if ! grep -qF "$ZINIT_LOADER_SNIPPET" ~/.zshrc; then
    log_info "Adding Zinit loader to ~/.zshrc..."
    echo -e "\n# Load Zinit\n$ZINIT_LOADER_SNIPPET" >> ~/.zshrc
else
    log_info "Zinit loader already present in ~/.zshrc."
fi

log_info "Zinit setup complete."
log_info "Please restart your shell or source ~/.zshrc to apply changes."
