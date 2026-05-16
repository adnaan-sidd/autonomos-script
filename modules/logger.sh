#!/usr/bin/env bash

# Core Logger Module for dev-bootstrap
# Provides structured, colored, and file-based logging.

LOG_LEVEL_DEBUG=0
LOG_LEVEL_INFO=1
LOG_LEVEL_WARN=2
LOG_LEVEL_ERROR=3

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

LOG_DIR="${LOG_DIR:-./logs}"
INSTALL_LOG="$LOG_DIR/install.log"
ERROR_LOG="$LOG_DIR/error.log"
DEBUG_LOG="$LOG_DIR/debug.log"

mkdir -p "$LOG_DIR"

log_msg() {
    local level=$1
    local msg=$2
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    local color=$NC
    local label="INFO"

    case $level in
        $LOG_LEVEL_DEBUG) color=$BLUE; label="DEBUG";;
        $LOG_LEVEL_INFO)  color=$GREEN; label="INFO";;
        $LOG_LEVEL_WARN)  color=$YELLOW; label="WARN";;
        $LOG_LEVEL_ERROR) color=$RED; label="ERROR";;
    esac

    # Print to console
    echo -e "${color}[${timestamp}] [${label}] ${msg}${NC}"

    # Print to file
    echo "[${timestamp}] [${label}] ${msg}" >> "$INSTALL_LOG"
    
    if [[ $level -eq $LOG_LEVEL_ERROR ]]; then
        echo "[${timestamp}] [${label}] ${msg}" >> "$ERROR_LOG"
    fi
    
    if [[ $level -eq $LOG_LEVEL_DEBUG ]]; then
        echo "[${timestamp}] [${label}] ${msg}" >> "$DEBUG_LOG"
    fi
}

log_debug() { log_msg $LOG_LEVEL_DEBUG "$1"; }
log_info()  { log_msg $LOG_LEVEL_INFO  "$1"; }
log_warn()  { log_msg $LOG_LEVEL_WARN  "$1"; }
log_error() { log_msg $LOG_LEVEL_ERROR "$1"; }

log_section() {
    echo -e "\n${BLUE}======================================================================${NC}"
    log_info "$1"
    echo -e "${BLUE}======================================================================${NC}\n"
}
