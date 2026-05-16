#!/usr/bin/env bash

# Package Manager Module for dev-bootstrap
# Abstracts package management operations.

pkg_update() {
    log_info "Updating package lists..."
    sudo apt-get update -y
}

pkg_install() {
    local pkgs="$@"
    log_info "Installing packages: $pkgs"
    sudo apt-get install -y $pkgs
}

pkg_remove() {
    local pkgs="$@"
    log_info "Removing packages: $pkgs"
    sudo apt-get remove -y $pkgs
}

pkg_is_installed() {
    dpkg -l "$1" >/dev/null 2>&1
}

# Add repository
pkg_add_repo() {
    local repo_url=$1
    local key_url=$2
    local name=$3
    
    if [[ -n "$key_url" ]]; then
        curl -fsSL "$key_url" | sudo gpg --dearmor -o "/usr/share/keyrings/$name-archive-keyring.gpg"
        echo "deb [signed-by=/usr/share/keyrings/$name-archive-keyring.gpg] $repo_url" | sudo tee "/etc/apt/sources.list.d/$name.list" > /dev/null
    else
        sudo add-apt-repository -y "$repo_url"
    fi
    pkg_update
}
