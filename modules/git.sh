#!/usr/bin/env bash

# Git Module for dev-bootstrap

install_git() {
    log_info "Installing Git..."
    pkg_install git git-lfs
    git lfs install
    
    # Optional config if provided
    if [[ -n "${GIT_USER_NAME:-}" ]]; then
        git config --global user.name "$GIT_USER_NAME"
    fi
    if [[ -n "${GIT_USER_EMAIL:-}" ]]; then
        git config --global user.email "$GIT_USER_EMAIL"
    fi
    
    validate_binary git
}

uninstall_git() {
    log_info "Uninstalling Git..."
    pkg_remove git git-lfs
}
