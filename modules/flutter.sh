#!/usr/bin/env bash

# Flutter Module for dev-bootstrap

install_flutter() {
    log_info "Installing Flutter..."
    
    # Prerequisites
    pkg_install clang cmake ninja-build pkg-config libgtk-3-dev
    
    local version=${1:-"stable"}
    local url="https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.19.0-stable.tar.xz"
    
    download_file "$url" "/tmp/flutter.tar.xz"
    sudo mkdir -p /opt/flutter
    sudo tar -xf /tmp/flutter.tar.xz -C /opt
    sudo chown -R $USER:$USER /opt/flutter
    
    # Add to PATH
    if ! grep -q "/opt/flutter/bin" "$HOME/.bashrc"; then
        echo 'export PATH=$PATH:/opt/flutter/bin' >> "$HOME/.bashrc"
    fi
    export PATH=$PATH:/opt/flutter/bin
    
    flutter doctor
}

uninstall_flutter() {
    log_info "Uninstalling Flutter..."
    sudo rm -rf /opt/flutter
    sed -i '/\/opt\/flutter\/bin/d' "$HOME/.bashrc"
}
