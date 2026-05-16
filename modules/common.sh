#!/usr/bin/env bash

# Common Module for dev-bootstrap
# Contains global variables and setup logic.

set -euo pipefail

export PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export MODULES_DIR="$PROJECT_ROOT/modules"
export CONFIGS_DIR="$PROJECT_ROOT/configs"
export LOGS_DIR="$PROJECT_ROOT/logs"
export CACHE_DIR="$PROJECT_ROOT/cache"
export STATE_DIR="$PROJECT_ROOT/state"
export TEMPLATES_DIR="$PROJECT_ROOT/templates"

# Load modules
source "$MODULES_DIR/logger.sh"
source "$MODULES_DIR/ui.sh"

# Global State Files
export INSTALLED_STATE="$STATE_DIR/installed.json"
export FAILED_STATE="$STATE_DIR/failed.json"
export VERSIONS_STATE="$STATE_DIR/versions.json"

# Architecture detection
export ARCH=$(uname -m)
case $ARCH in
    x86_64)  export ARCH_NAME="amd64" ;;
    aarch64) export ARCH_NAME="arm64" ;;
    *)       export ARCH_NAME="unknown" ;;
esac

# OS Detection
if [ -f /etc/os-release ]; then
    . /etc/os-release
    export OS_NAME=$ID
    export OS_VERSION=$VERSION_ID
else
    export OS_NAME="unknown"
    export OS_VERSION="unknown"
fi

# Dependency management
check_command() {
    command -v "$1" >/dev/null 2>&1
}

# Ensure whiptail is installed
if ! check_command whiptail; then
    echo "Installing whiptail (required for UI)..."
    sudo apt-get update -y && sudo apt-get install -y whiptail
fi
