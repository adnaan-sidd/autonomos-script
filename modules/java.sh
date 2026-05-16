#!/usr/bin/env bash

# Java Module for dev-bootstrap

install_java() {
    local version=${1:-"17"} # Default to Java 17 LTS
    log_info "Installing OpenJDK $version..."
    
    pkg_install "openjdk-${version}-jdk"
    
    # Set JAVA_HOME
    local java_path=$(readlink -f $(which java) | sed "s:/bin/java::")
    echo "export JAVA_HOME=$java_path" | sudo tee /etc/profile.d/java.sh
    
    validate_binary java
    validate_binary javac
}

uninstall_java() {
    log_info "Uninstalling OpenJDK..."
    sudo apt-get remove -y "openjdk-*"
    sudo rm -f /etc/profile.d/java.sh
}
