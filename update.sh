#!/usr/bin/env bash

# Update Script for dev-bootstrap
# Updates all installed tools.

source "$(dirname "$0")/modules/common.sh"

update_all() {
    log_info "Updating all installed tools..."
    sudo apt-get update && sudo apt-get upgrade -y
    
    # Specific tool updates
    if command -v npm >/dev/null 2>&1; then npm install -g npm@latest; fi
    if command -v rustup >/dev/null 2>&1; then rustup update; fi
    if command -v flutter >/dev/null 2>&1; then flutter upgrade; fi
    if command -v gcloud >/dev/null 2>&1; then gcloud components update; fi
}

update_all
