#!/usr/bin/env bash

# Permissions Module for dev-bootstrap
# Handles sudo and file permissions.

ensure_sudo() {
    if [[ $EUID -ne 0 ]]; then
        log_info "Requesting sudo privileges..."
        sudo -v
        # Keep-alive sudo until script finishes
        while true; do sudo -n true; sleep 60; kill -0 "$$" || exit; done 2>/dev/null &
    fi
}

fix_permissions() {
    local path=$1
    local user=${2:-$USER}
    sudo chown -R "$user":"$user" "$path"
}
