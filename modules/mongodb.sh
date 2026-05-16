#!/usr/bin/env bash

# MongoDB Module for dev-bootstrap

install_mongodb() {
    log_info "Installing MongoDB..."
    
    pkg_add_repo "https://repo.mongodb.org/apt/ubuntu $(lsb_release -cs)/mongodb-org/7.0 multiverse" \
                 "https://www.mongodb.org/static/pgp/server-7.0.asc" \
                 "mongodb"
    
    pkg_install mongodb-org
    
    validate_binary mongod
}

uninstall_mongodb() {
    log_info "Uninstalling MongoDB..."
    pkg_remove mongodb-org
    sudo rm -f /etc/apt/sources.list.d/mongodb.list
}
