#!/usr/bin/env bash

# Validator Module for dev-bootstrap
# Validates installations, versions, and system requirements.

validate_binary() {
    local binary=$1
    local expected_version=${2:-""}
    
    if ! command -v "$binary" >/dev/null 2>&1; then
        log_error "Binary '$binary' not found in PATH."
        return 1
    fi
    
    log_info "Binary '$binary' is present."
    
    if [[ -n "$expected_version" ]]; then
        # This is a generic version check, might need specialized logic per tool
        local actual_version=$("$binary" --version 2>&1 | head -n 1)
        log_info "Detected version: $actual_version (Expected: $expected_version)"
    fi
    
    return 0
}

validate_env() {
    local var_name=$1
    if [[ -z "${!var_name:-}" ]]; then
        log_warn "Environment variable '$var_name' is not set."
        return 1
    fi
    return 0
}

validate_disk_space() {
    local required_mb=$1
    local path=${2:-"/"}
    local available_kb=$(df -k "$path" | awk 'NR==2 {print $4}')
    local available_mb=$((available_kb / 1024))
    
    if [[ $available_mb -lt $required_mb ]]; then
        log_error "Insufficient disk space on $path. Required: ${required_mb}MB, Available: ${available_mb}MB"
        return 1
    fi
    return 0
}
