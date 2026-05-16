#!/usr/bin/env bash

# Rust Module for dev-bootstrap

install_rust() {
    log_info "Installing Rust via rustup..."
    
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    
    source "$HOME/.cargo/env"
    
    # Install common components
    rustup component add rust-analyzer clippy rustfmt
    
    validate_binary cargo
    validate_binary rustc
}

uninstall_rust() {
    log_info "Uninstalling Rust..."
    if command -v rustup >/dev/null 2>&1; then
        rustup self uninstall -y
    fi
}
