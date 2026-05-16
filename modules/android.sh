#!/usr/bin/env bash

# Android Module for dev-bootstrap

install_android() {
    log_info "Installing Android Studio and SDK..."
    
    # Install through snap
    sudo snap install android-studio --classic
    
    log_info "Android Studio installed via snap. Please run it to complete SDK setup."
}

uninstall_android() {
    sudo snap remove android-studio
}
