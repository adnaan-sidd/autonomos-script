#!/usr/bin/env bash

# GitHub CLI Module for dev-bootstrap

install_github() {
    log_info "Installing GitHub CLI..."
    
    pkg_add_repo "https://cli.github.com/packages stable main" \
                 "https://cli.github.com/packages/githubcli-archive-keyring.gpg" \
                 "github-cli"
    
    pkg_install gh
    
    validate_binary gh
}

uninstall_github() {
    log_info "Uninstalling GitHub CLI..."
    pkg_remove gh
    sudo rm -f /etc/apt/sources.list.d/github-cli.list
}
