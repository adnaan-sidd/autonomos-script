#!/usr/bin/env bash

# Main Install Script for dev-bootstrap
# Orchestrates the installation process.

source "$(dirname "$0")/modules/common.sh"
source "$MODULES_DIR/permissions.sh"
source "$MODULES_DIR/networking.sh"
source "$MODULES_DIR/detection.sh"
source "$MODULES_DIR/validator.sh"
source "$MODULES_DIR/retry.sh"
source "$MODULES_DIR/dependency.sh"
source "$MODULES_DIR/rollback.sh"
source "$MODULES_DIR/cleanup.sh"
source "$MODULES_DIR/package-manager.sh"

# Load all tool modules
for f in "$MODULES_DIR"/*.sh; do
    source "$f"
done

install_tool() {
    local tool=$1
    local version=${2:-""}
    
    log_section "Installing $tool"
    
    # Check dependencies first
    resolve_dependencies "$tool"
    
    case $tool in
        node) install_node "$version" ;;
        python) install_python "$version" ;;
        java) install_java "$version" ;;
        go) install_go "$version" ;;
        rust) install_rust ;;
        docker) install_docker ;;
        kubernetes) install_kubernetes ;;
        terraform) install_terraform ;;
        aws) install_aws ;;
        github) install_github ;;
        postgres) install_postgres ;;
        mongodb) install_mongodb ;;
        flutter) install_flutter "$version" ;;
        android) install_android ;;
        cuda) install_cuda ;;
        ai-tools) install_ai_tools ;;
        ollama) install_ollama ;;
        vscode) install_vscode ;;
        git) install_git ;;
        zsh) install_zsh ;;
        shell-utils) install_shell_utils ;;
        *) log_error "Unknown tool: $tool"; return 1 ;;
    esac
    
    # Update state
    echo "{\"$tool\": \"installed\", \"version\": \"$version\", \"date\": \"$(date)\"}" >> "$INSTALLED_STATE"
    log_info "$tool installation completed successfully."
}

show_main_menu() {
    local choices=$(ui_checklist "Tool Selection" "Select the tools you want to install:" \
        "node" "Node.js (LTS)" ON \
        "python" "Python 3" ON \
        "git" "Git" ON \
        "shell-utils" "Shell Utilities" ON \
        "docker" "Docker & Compose" OFF \
        "go" "Go" OFF \
        "rust" "Rust" OFF \
        "vscode" "VS Code" OFF \
        "zsh" "ZSH & Oh My Zsh" OFF \
        "ai-tools" "AI CLIs (Gemini, Claude, OpenAI)" OFF \
        "ollama" "Ollama" OFF \
        "kubernetes" "Kubernetes Tools" OFF \
        "terraform" "Terraform" OFF \
        "aws" "AWS CLI" OFF \
        "postgres" "PostgreSQL" OFF \
        "flutter" "Flutter" OFF \
        "android" "Android Studio" OFF)

    if [[ -n "$choices" ]]; then
        for choice in $choices; do
            # Remove quotes
            choice=$(echo $choice | sed 's/"//g')
            install_tool "$choice"
        done
    fi
}

main() {
    ensure_sudo
    check_connectivity || { log_error "No internet connectivity."; exit 1; }
    
    if [[ $# -eq 0 ]]; then
        show_main_menu
    else
        # CLI mode: node=20 python=3.12
        for arg in "$@"; do
            if [[ $arg == *=* ]]; then
                tool="${arg%%=*}"
                version="${arg#*=}"
                install_tool "$tool" "$version"
            else
                install_tool "$arg"
            fi
        done
    fi
    
    cleanup_temp
    log_section "Installation Finished!"
}

main "$@"
