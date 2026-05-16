#!/usr/bin/env bash

# AI Tools Module for dev-bootstrap

install_ai_tools() {
    log_info "Installing AI CLIs..."
    
    # Gemini CLI (example using npm)
    sudo npm install -g @google/generative-ai
    
    # Claude CLI
    sudo npm install -g @anthropic-ai/sdk
    
    # OpenAI CLI
    python3 -m pip install --user openai
    
    log_info "AI tools installed."
}

uninstall_ai_tools() {
    sudo npm uninstall -g @google/generative-ai @anthropic-ai/sdk
    python3 -m pip uninstall -y openai
}
