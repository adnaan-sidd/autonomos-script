#!/usr/bin/env bash

# Node.js Module for dev-bootstrap

install_node() {
    local version=${1:-"lts"}
    log_info "Installing Node.js (version: $version)..."
    
    # Use NodeSource for Node.js installation
    if [[ "$version" == "lts" ]]; then
        curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
    else
        curl -fsSL "https://deb.nodesource.com/setup_${version}.x" | sudo -E bash -
    fi
    
    pkg_install nodejs
    
    # Install common global packages
    sudo npm install -g npm@latest
    sudo npm install -g yarn pnpm
    
    validate_binary node
    validate_binary npm
}

uninstall_node() {
    log_info "Uninstalling Node.js..."
    pkg_remove nodejs
    sudo rm -rf /etc/apt/sources.list.d/nodesource.list
}
