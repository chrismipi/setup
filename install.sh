#!/bin/bash

# --- Configuration ---
REPO_URL="https://github.com/your_username/your_dotfiles_repo.git" # TODO: Replace with your actual GitHub repository URL
INSTALL_DIR="$HOME/.dotfiles" # Or any other preferred installation directory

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

# --- Main Installation Logic ---

log_info "Starting dotfiles setup..."

# 1. Clone the repository
if [ -d "$INSTALL_DIR" ]; then
    log_warn "Installation directory '$INSTALL_DIR' already exists. Pulling latest changes..."
    (cd "$INSTALL_DIR" && git pull) || log_error "Failed to pull latest changes."
else
    log_info "Cloning dotfiles repository into '$INSTALL_DIR'..."
    git clone "$REPO_URL" "$INSTALL_DIR" || log_error "Failed to clone repository."
fi

# 2. Navigate into the cloned directory
cd "$INSTALL_DIR" || log_error "Failed to change directory to '$INSTALL_DIR'."

# 3. Execute individual setup scripts
log_info "Executing individual setup scripts..."

SCRIPTS_DIR="./scripts"

if [ -d "$SCRIPTS_DIR" ]; then
    # Ensure scripts are executable
    chmod +x "$SCRIPTS_DIR"/*.sh 2>/dev/null

    # Execute setup scripts
    "$SCRIPTS_DIR/setup_zsh.sh" || log_error "Zsh setup failed."
    "$SCRIPTS_DIR/setup_zinit.sh" || log_error "Zinit setup failed."
    "$SCRIPTS_DIR/setup_vim.sh" || log_error "Vim setup failed."
    "$SCRIPTS_DIR/setup_mise.sh" || log_error "Mise setup failed."
else
    log_error "No 'scripts/' directory found. Cannot proceed with setup."
fi

log_info "Dotfiles setup complete!"
log_info "Please remember to replace 'your_username/your_dotfiles_repo.git' with your actual repository URL in this script."
log_info "You may need to restart your shell for all changes to take effect."
