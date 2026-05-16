#!/usr/bin/env bash

# Kubernetes Module for dev-bootstrap

install_kubernetes() {
    log_info "Installing kubectl and Helm..."
    
    # kubectl
    local k8s_version=$(curl -L -s https://dl.k8s.io/release/stable.txt)
    curl -LO "https://dl.k8s.io/release/${k8s_version}/bin/linux/${ARCH_NAME}/kubectl"
    sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
    rm kubectl
    
    # Helm
    curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
    
    # Kind (for local clusters)
    curl -Lo ./kind "https://kind.sigs.k8s.io/dl/v0.22.0/kind-linux-${ARCH_NAME}"
    chmod +x ./kind
    sudo mv ./kind /usr/local/bin/kind
    
    validate_binary kubectl
    validate_binary helm
    validate_binary kind
}

uninstall_kubernetes() {
    log_info "Uninstalling Kubernetes tools..."
    sudo rm -f /usr/local/bin/kubectl /usr/local/bin/helm /usr/local/bin/kind
}
