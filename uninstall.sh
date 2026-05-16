#!/usr/bin/env bash

# Uninstall Script for dev-bootstrap

source "$(dirname "$0")/modules/common.sh"
for f in "$MODULES_DIR"/*.sh; do source "$f"; done

uninstall_tool() {
    local tool=$1
    log_section "Uninstalling $tool"
    
    case $tool in
        node) uninstall_node ;;
        python) uninstall_python ;;
        java) uninstall_java ;;
        go) uninstall_go ;;
        rust) uninstall_rust ;;
        docker) uninstall_docker ;;
        kubernetes) uninstall_kubernetes ;;
        terraform) uninstall_terraform ;;
        aws) uninstall_aws ;;
        github) uninstall_github ;;
        postgres) uninstall_postgres ;;
        mongodb) uninstall_mongodb ;;
        flutter) uninstall_flutter ;;
        android) uninstall_android ;;
        cuda) uninstall_cuda ;;
        ai-tools) uninstall_ai_tools ;;
        ollama) uninstall_ollama ;;
        vscode) uninstall_vscode ;;
        git) uninstall_git ;;
        zsh) uninstall_zsh ;;
        *) log_error "Unknown tool: $tool"; return 1 ;;
    esac
}

if [[ $# -eq 0 ]]; then
    log_info "Please specify tools to uninstall or 'all'."
else
    for arg in "$@"; do
        uninstall_tool "$arg"
    done
fi
