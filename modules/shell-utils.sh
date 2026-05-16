#!/usr/bin/env bash

# Shell Utilities Module for dev-bootstrap

install_shell_utils() {
    log_info "Installing shell utilities..."
    pkg_install curl wget unzip jq tmux htop tree build-essential
    
    # Install fzf
    if ! command -v fzf >/dev/null 2>&1; then
        git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
        ~/.fzf/install --all
    fi
    
    # Install bat (modern cat)
    pkg_install bat
    mkdir -p ~/.local/bin
    ln -sf /usr/bin/batcat ~/.local/bin/bat
    
    validate_binary tmux
    validate_binary jq
}
