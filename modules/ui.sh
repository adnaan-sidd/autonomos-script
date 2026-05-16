#!/usr/bin/env bash

# UI Module for dev-bootstrap
# Handles TUI elements using whiptail.

ui_confirm() {
    local title=$1
    local msg=$2
    if whiptail --title "$title" --yesno "$msg" 10 60; then
        return 0
    else
        return 1
    fi
}

ui_msg() {
    local title=$1
    local msg=$2
    whiptail --title "$title" --msgbox "$msg" 10 60
}

ui_input() {
    local title=$1
    local msg=$2
    local default=$3
    whiptail --title "$title" --inputbox "$msg" 10 60 "$default" 3>&1 1>&2 2>&3
}

ui_menu() {
    local title=$1
    local msg=$2
    shift 2
    whiptail --title "$title" --menu "$msg" 15 60 8 "$@" 3>&1 1>&2 2>&3
}

ui_checklist() {
    local title=$1
    local msg=$2
    shift 2
    whiptail --title "$title" --checklist "$msg" 20 60 12 "$@" 3>&1 1>&2 2>&3
}

ui_progress() {
    local title=$1
    local msg=$2
    local percent=$3
    echo "$percent" | whiptail --title "$title" --gauge "$msg" 6 50 0
}
