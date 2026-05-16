#!/usr/bin/env bash

# Dependency Module for dev-bootstrap
# Manages the dependency graph and ensures prerequisites are installed.

declare -A DEPENDENCIES

# Define dependencies
DEPENDENCIES[flutter]="java android-sdk"
DEPENDENCIES[kubernetes]="docker"
DEPENDENCIES[gemini-cli]="node"
DEPENDENCIES[claude-cli]="node"
DEPENDENCIES[openai-cli]="python"
DEPENDENCIES[cuda]="nvidia-driver"

resolve_dependencies() {
    local tool=$1
    local deps=${DEPENDENCIES[$tool]:-""}
    
    if [[ -n "$deps" ]]; then
        log_info "Resolving dependencies for $tool: $deps"
        for dep in $deps; do
            if ! is_installed "$dep"; then
                log_info "Installing missing dependency: $dep"
                install_tool "$dep"
            fi
        done
    fi
}

is_installed() {
    local tool=$1
    # Check state file first
    if grep -q "\"$tool\":" "$INSTALLED_STATE" 2>/dev/null; then
        return 0
    fi
    
    # Then check command existence
    case $tool in
        android-sdk) [[ -d "${ANDROID_HOME:-}" ]] || [[ -d "$HOME/Android/Sdk" ]] ;;
        java) command -v java >/dev/null 2>&1 ;;
        *) command -v "$tool" >/dev/null 2>&1 ;;
    esac
}
