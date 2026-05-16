#!/usr/bin/env bash

# PostgreSQL Module for dev-bootstrap

install_postgres() {
    log_info "Installing PostgreSQL..."
    
    pkg_add_repo "http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" \
                 "https://www.postgresql.org/media/keys/ACCC4CF8.asc" \
                 "pgdg"
    
    pkg_install postgresql-16 postgresql-client-16
    
    validate_binary psql
}

uninstall_postgres() {
    log_info "Uninstalling PostgreSQL..."
    pkg_remove "postgresql-*"
    sudo rm -f /etc/apt/sources.list.d/pgdg.list
}
