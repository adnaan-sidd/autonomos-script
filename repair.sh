#!/usr/bin/env bash

# Repair Script for dev-bootstrap
# Reinstalls or fixes broken components.

source "$(dirname "$0")/modules/common.sh"

repair_tool() {
    local tool=$1
    log_info "Repairing $tool..."
    # Simply reinstall for now as a robust repair strategy
    ./uninstall.sh "$tool"
    ./install.sh "$tool"
}

if [[ $# -eq 0 ]]; then
    log_info "Please specify tools to repair."
else
    for arg in "$@"; do
        repair_tool "$arg"
    done
fi
