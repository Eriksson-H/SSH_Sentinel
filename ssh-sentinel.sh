#!/bin/bash

# SSH Sentinel
# SSH Security Log Analyzer
# Author: Wilhelm Lundberg
# Applied Script CS26

# Script information
SCRIPT_NAME="SSH Sentinel"
VERSION="0.1.0"

# Display help information
show_help() {
    echo "$SCRIPT_NAME v$VERSION"
    echo ""
    echo "Usage: ./ssh-sentinel.sh [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  --help       Display help information"
    echo "  --version    Display script version"
    echo ""
}

# Check operating system
check_os() {
    if [[ "$(uname -s)" != "Linux" ]]; then
        echo "Error: This script requires Linux." >&2
        exit 1
    fi
}

# Check required dependencies
check_dependencies() {
    local cmd

    for cmd in uname awk sort uniq; do
        if ! command -v "$cmd" > /dev/null 2>&1; then
            echo "Error: Required command '$cmd' is missing." >&2
            exit 1
        fi
    done
}

# Validate log file
validate_logfile() {
    local logfile="$1"

    # Check if file exists
    if [[ ! -f "$logfile" ]]; then
        echo "Error: Log file not found or not a regular file." >&2
        exit 1
    fi

    # Check read permissions
    if [[ ! -r "$logfile" ]]; then
        echo "Error: Log file is not readable." >&2
        exit 1
    fi

    # Check if file is empty
    if [[ ! -s "$logfile" ]]; then
        echo "Error: Log file is empty." >&2
        exit 1
    fi
}

# Main

# Verify execution environment
check_dependencies
check_os

# Check number of arguments
if [[ $# -ne 1 ]]; then
    echo "Error: Expected exactly one argument." >&2
    echo "Use --help for usage information." >&2
    exit 2
fi

# Handle command-line options
case "$1" in
    --help)
        show_help
        exit 0
        ;;
    --version)
        echo "$SCRIPT_NAME v$VERSION"
        exit 0
        ;;
    -*)
        echo "Error: Unknown option: $1" >&2
        echo "Use --help for usage information." >&2
        exit 2
        ;;
    *)
        validate_logfile "$1"
        echo "Log file validated successfully."
        ;;
esac
