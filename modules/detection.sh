#!/usr/bin/env bash

# Detection Module for dev-bootstrap
# Detects system features like GPU, WSL, etc.

detect_gpu() {
    if command -v nvidia-smi >/dev/null 2>&1; then
        log_info "NVIDIA GPU detected."
        return 0
    fi
    
    if lspci | grep -i nvidia >/dev/null 2>&1; then
        log_info "NVIDIA GPU hardware detected but drivers might be missing."
        return 0
    fi
    
    log_warn "No NVIDIA GPU detected."
    return 1
}

is_wsl() {
    if grep -qi microsoft /proc/version 2>/dev/null; then
        return 0
    fi
    return 1
}

is_container() {
    if [ -f /.dockerenv ] || grep -q "docker" /proc/1/cgroup 2>/dev/null; then
        return 0
    fi
    return 1
}

get_total_ram() {
    free -m | awk '/^Mem:/{print $2}'
}

get_cpu_cores() {
    nproc
}
