#!/usr/bin/env bash

# Cleanup Module for dev-bootstrap

cleanup_temp() {
    log_info "Cleaning up temporary files..."
    rm -rf /tmp/awscliv2.zip /tmp/aws /tmp/go*.tar.gz /tmp/flutter.tar.xz
}

cleanup_cache() {
    log_info "Cleaning up cache..."
    rm -rf "$CACHE_DIR"/*
}
