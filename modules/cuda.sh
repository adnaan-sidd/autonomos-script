#!/usr/bin/env bash

# CUDA Module for dev-bootstrap

install_cuda() {
    log_info "Installing CUDA Toolkit..."
    
    if ! detect_gpu; then
        log_error "NVIDIA GPU not detected. Skipping CUDA installation."
        return 1
    fi
    
    # Add NVIDIA repository
    pkg_add_repo "https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2204/x86_64 /" \
                 "https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2204/x86_64/7fa2af80.pub" \
                 "cuda"
    
    pkg_install cuda-toolkit-12-3
    
    validate_binary nvcc
}

uninstall_cuda() {
    pkg_remove "cuda-*"
    sudo rm -f /etc/apt/sources.list.d/cuda.list
}
