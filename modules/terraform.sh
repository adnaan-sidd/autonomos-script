#!/usr/bin/env bash

# Terraform Module for dev-bootstrap

install_terraform() {
    log_info "Installing Terraform..."
    
    pkg_add_repo "https://apt.releases.hashicorp.com $(lsb_release -cs) main" \
                 "https://apt.releases.hashicorp.com/gpg" \
                 "hashicorp"
    
    pkg_install terraform
    
    validate_binary terraform
}

uninstall_terraform() {
    log_info "Uninstalling Terraform..."
    pkg_remove terraform
    sudo rm -f /etc/apt/sources.list.d/hashicorp.list
}
