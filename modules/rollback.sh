#!/usr/bin/env bash

# Rollback Module for dev-bootstrap
# Handles cleanup and restoration after failure.

declare -a ROLLBACK_STACK

add_rollback() {
    local cmd=$1
    ROLLBACK_STACK+=("$cmd")
}

execute_rollback() {
    log_warn "Failure detected. Executing rollback..."
    for (( i=${#ROLLBACK_STACK[@]}-1; i>=0; i-- )); do
        log_info "Rolling back: ${ROLLBACK_STACK[i]}"
        eval "${ROLLBACK_STACK[i]}" || log_error "Rollback command failed: ${ROLLBACK_STACK[i]}"
    done
}
