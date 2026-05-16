#!/usr/bin/env bash

# Networking Module for dev-bootstrap
# Handles connectivity checks and downloads.

check_connectivity() {
    local host=${1:-"google.com"}
    if ping -c 1 "$host" >/dev/null 2>&1; then
        return 0
    fi
    return 1
}

download_file() {
    local url=$1
    local dest=$2
    log_info "Downloading $url to $dest..."
    mkdir -p "$(dirname "$dest")"
    curl -L "$url" -o "$dest"
}

get_latest_github_release() {
    local repo=$1
    curl -s "https://api.github.com/repos/$repo/releases/latest" | jq -r .tag_name
}
