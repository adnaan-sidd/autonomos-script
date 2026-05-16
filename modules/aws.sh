#!/usr/bin/env bash

# AWS CLI Module for dev-bootstrap

install_aws() {
    log_info "Installing AWS CLI..."
    
    local url="https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip"
    if [[ "$ARCH_NAME" == "arm64" ]]; then
        url="https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip"
    fi
    
    download_file "$url" "/tmp/awscliv2.zip"
    unzip -q /tmp/awscliv2.zip -d /tmp
    sudo /tmp/aws/install --update
    rm -rf /tmp/aws /tmp/awscliv2.zip
    
    validate_binary aws
}

uninstall_aws() {
    log_info "Uninstalling AWS CLI..."
    sudo rm -rf /usr/local/aws-cli /usr/local/bin/aws /usr/local/bin/aws_completer
}
