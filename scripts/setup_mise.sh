#!/bin/bash

# --- Helper Functions ---
log_info() {
    echo -e "\e[32mINFO:\e[0m $1"
}

log_error() {
    echo -e "\e[31mERROR:\e[0m $1"
    exit 1
}

# --- Mise Setup ---
log_info "Setting up Mise..."

# 1. Check if Mise is already installed
if command -v mise &> /dev/null; then
    log_info "Mise is already installed."
else
    log_info "Mise not found. Installing..."
    # 2. Install Mise using the official installer script
    curl -s https://mise.run | sh || log_error "Failed to install Mise."
    # Add mise to the PATH for the current session
    export PATH="$HOME/.local/bin:$PATH"
fi

# 3. Add Mise shell integration to .zshrc if not already present
MISE_ACTIVATION_SNIPPET='eval "$(~/.local/bin/mise activate zsh)"'
if ! grep -qF 'mise activate zsh' ~/.zshrc; then
    log_info "Adding Mise activation to ~/.zshrc..."
    echo -e "\n# Activate Mise for Zsh\n$MISE_ACTIVATION_SNIPPET" >> ~/.zshrc
else
    log_info "Mise activation already present in ~/.zshrc."
fi

log_info "Mise setup complete."
log_info "Please restart your shell or source ~/.zshrc to apply changes."
