#!/usr/bin/env bash

# Docker Module for dev-bootstrap

install_docker() {
    log_info "Installing Docker and Docker Compose..."
    
    # Add Docker's official GPG key and repository
    pkg_add_repo "https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" \
                 "https://download.docker.com/linux/ubuntu/gpg" \
                 "docker"
    
    pkg_install docker-ce docker-ce-cli containerd.io docker-compose-plugin
    
    # Add user to docker group
    sudo usermod -aG docker $USER
    
    validate_binary docker
    validate_binary docker-compose
}

uninstall_docker() {
    log_info "Uninstalling Docker..."
    pkg_remove docker-ce docker-ce-cli containerd.io docker-compose-plugin
    sudo rm -f /etc/apt/sources.list.d/docker.list
}
