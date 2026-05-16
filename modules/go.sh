#!/usr/bin/env bash

# Go Module for dev-bootstrap

install_go() {
    local version=${1:-"1.24"}
    log_info "Installing Go $version..."
    
    local url="https://go.dev/dl/go${version}.linux-${ARCH_NAME}.tar.gz"
    local dest="/tmp/go${version}.tar.gz"
    
    download_file "$url" "$dest"
    sudo rm -rf /usr/local/go
    sudo tar -C /usr/local -xzf "$dest"
    
    # Add to PATH
    if ! grep -q "/usr/local/go/bin" "$HOME/.bashrc"; then
        echo 'export PATH=$PATH:/usr/local/go/bin:$HOME/go/bin' >> "$HOME/.bashrc"
    fi
    
    export PATH=$PATH:/usr/local/go/bin:$HOME/go/bin
    
    validate_binary go
}

uninstall_go() {
    log_info "Uninstalling Go..."
    sudo rm -rf /usr/local/go
    sed -i '/\/usr\/local\/go\/bin/d' "$HOME/.bashrc"
}
