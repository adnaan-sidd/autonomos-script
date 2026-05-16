#!/usr/bin/env bash

# Ollama Module for dev-bootstrap

install_ollama() {
    log_info "Installing Ollama..."
    curl -fsSL https://ollama.com/install.sh | sh
    
    # Pull a default model
    ollama pull llama3
    
    validate_binary ollama
}

uninstall_ollama() {
    log_info "Uninstalling Ollama..."
    sudo systemctl stop ollama
    sudo systemctl disable ollama
    sudo rm -f /usr/local/bin/ollama
    sudo rm -rf /usr/share/ollama
}
