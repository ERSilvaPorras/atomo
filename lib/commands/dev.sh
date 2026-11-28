#!/usr/bin/env sh

set -eu

dev() {
    COMMAND="${1:-}"
    shift

    case "$COMMAND" in
        sync)
            . "$SCRIPT_DIR/../lib/commands/dev/stage.sh"
            dev_stage "$@"
            ;;
        *)
            printf "Command not found\n"
            ;;
    esac
}