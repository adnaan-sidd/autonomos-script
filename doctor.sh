#!/usr/bin/env bash

# Doctor Script for dev-bootstrap
# Performs system diagnostics.

source "$(dirname "$0")/modules/common.sh"
source "$MODULES_DIR/validator.sh"
source "$MODULES_DIR/detection.sh"

log_section "System Diagnostics"

echo "OS: $OS_NAME $OS_VERSION"
echo "Arch: $ARCH"
echo "RAM: $(get_total_ram) MB"
echo "CPU Cores: $(get_cpu_cores)"

log_section "Binary Validation"
binaries=("node" "npm" "python3" "pip3" "go" "cargo" "docker" "kubectl" "terraform" "aws" "gh" "psql" "flutter" "ollama" "code" "git" "zsh")

for bin in "${binaries[@]}"; do
    if command -v "$bin" >/dev/null 2>&1; then
        echo -e "[OK] $bin: $($bin --version 2>&1 | head -n 1)"
    else
        echo -e "[FAIL] $bin: Not found"
    fi
done

log_section "Path Validation"
echo "PATH: $PATH"

log_section "Connectivity"
if ping -c 1 google.com >/dev/null 2>&1; then
    echo "[OK] Internet connection"
else
    echo "[FAIL] No internet connection"
fi
