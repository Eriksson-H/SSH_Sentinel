#!/bin/bash

# SSH Sentinel
# SSH Security Log Analyzer
# Author: Wilhelm Lundberg
# Applied Script CS26

# Detect errors in pipelines
set -o pipefail

# Script information
SCRIPT_NAME="SSH Sentinel"
VERSION="0.1.0"

# Display help information
show_help() {
    echo "$SCRIPT_NAME v$VERSION"
    echo ""
    echo "Analyze failed SSH password attempts in a log file."
    echo "Only IPv4 addresses are currently supported."
    echo ""
    echo "Usage:"
    echo "  ./ssh-sentinel.sh <logfile>"
    echo "  ./ssh-sentinel.sh --help"
    echo "  ./ssh-sentinel.sh --version"
	echo "  ./ssh-sentinel.sh --examples"
    echo ""
    echo "Options:"
    echo "  --help       Display help information"
    echo "  --version    Display script version"
	echo "  --examples   Display usage examples"
    echo ""
    echo "Example:"
    echo "  ./ssh-sentinel.sh tests/test-auth.log"
    echo ""
}

# Display usage examples without running them
show_examples() {
    echo "Usage examples:"
    echo "  ./ssh-sentinel.sh tests/test-auth.log"
    echo "  ./ssh-sentinel.sh --help"
    echo "  ./ssh-sentinel.sh --version"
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

# Analyze failed SSH login attempts
analyze_logfile() {
    local logfile="$1"
    local results

    # Extract and count valid source IPv4 addresses
    if ! results=$(awk '
        NF >= 10 &&
        /(^|[[:space:]])sshd(-session)?\[[0-9]+\]: Failed password for / &&
        $(NF-4) == "from" &&
        $(NF-2) == "port" &&
        $NF == "ssh2" {

            ip = $(NF-3)

            # Verify that the address contains four octets
            if (split(ip, parts, "[.]") != 4) {
                next
            }

            # Validate each octet
            for (i = 1; i <= 4; i++) {
                if (parts[i] !~ /^(0|[1-9][0-9]?[0-9]?)$/ ||
                    parts[i] > 255) {
                    next
                }
            }

            # Print only valid IPv4 addresses
            print ip
        }
    ' < "$logfile" | sort | uniq -c | sort -nr); then
        echo "Error: Failed to analyze log file." >&2
        exit 1
    fi

    # Check if any matching attempts were found
    if [[ -z "$results" ]]; then
        echo "No matching failed SSH password attempts found."
    else
        echo "Failed SSH login attempts by IPv4 address:"
        echo ""
        printf '%s\n' "$results"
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
	--examples)
        show_examples
        exit 0
        ;;
    -*)
        echo "Error: Unknown option: $1" >&2
        echo "Use --help for usage information." >&2
        exit 2
        ;;
    *)
        validate_logfile "$1"
        analyze_logfile "$1"
        ;;
esac
