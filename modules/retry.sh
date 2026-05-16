#!/usr/bin/env bash

# Retry Module for dev-bootstrap
# Provides retry logic for commands.

with_retry() {
    local max_attempts=${RETRY_LIMIT:-3}
    local wait_time=${RETRY_DELAY:-2}
    local attempt=1
    local cmd="$@"

    until $cmd; do
        if (( attempt >= max_attempts )); then
            log_error "Command failed after $attempt attempts: $cmd"
            return 1
        fi
        log_warn "Command failed. Retrying in $wait_time seconds... (Attempt $attempt/$max_attempts)"
        sleep "$wait_time"
        (( attempt++ ))
        wait_time=$(( wait_time * 2 )) # Exponential backoff
    done
}
