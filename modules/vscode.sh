#!/usr/bin/env bash

# VS Code Module for dev-bootstrap

install_vscode() {
    log_info "Installing VS Code..."
    
    pkg_add_repo "https://packages.microsoft.com/repos/code stable main" \
                 "https://packages.microsoft.com/keys/microsoft.asc" \
                 "vscode"
    
    pkg_install code
    
    # Install some common extensions
    code --install-extension ms-vscode.cpptools
    code --install-extension ms-python.python
    code --install-extension ms-azuretools.vscode-docker
    
    validate_binary code
}

uninstall_vscode() {
    pkg_remove code
    sudo rm -f /etc/apt/sources.list.d/vscode.list
}
