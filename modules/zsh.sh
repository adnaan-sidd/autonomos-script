#!/usr/bin/env bash

# ZSH Module for dev-bootstrap

install_zsh() {
    log_info "Installing ZSH and Oh My Zsh..."
    
    pkg_install zsh
    
    # Install Oh My Zsh (non-interactive)
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
    
    # Install plugins
    git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
    
    # Set theme
    sed -i 's/ZSH_THEME="robbyrussell"/ZSH_THEME="agnoster"/' ~/.zshrc
    
    validate_binary zsh
}

uninstall_zsh() {
    pkg_remove zsh
    rm -rf ~/.oh-my-zsh ~/.zshrc
}
