#!/usr/bin/env bash

# Python Module for dev-bootstrap

install_python() {
    local version=${1:-"3"}
    log_info "Installing Python $version and essential tools..."
    
    pkg_install "python${version}" "python${version}-venv" "python3-pip" build-essential libssl-dev zlib1g-dev \
                libbz2-dev libreadline-dev libsqlite3-dev curl \
                libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev

    # Upgrade pip
    python3 -m pip install --upgrade pip
    
    # Install common tools
    python3 -m pip install --user pipenv poetry ruff
    
    validate_binary python3
    validate_binary pip3
}

uninstall_python() {
    log_info "Uninstalling Python-related packages..."
    # Usually we don't want to remove system python, so we only remove the tools we added
    python3 -m pip uninstall -y pipenv poetry ruff
}
