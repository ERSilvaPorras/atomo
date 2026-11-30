#!/bin/sh

set -eu

backup_images() {
    REPO_BACKUP_URL="git@github.com:ERSilvaPorras/server-setup.git"
    INSTALL_DIR="$HOME/Documents/git/server-setup"

    printf "➜ Checking if docker is installed...   "
    if ! command -v docker >/dev/null 2>&1; then
        printf "✘\n"
        return 1
    fi

    images=$(docker image ls --format "{{.Repository}}:{{.Tag}}" | grep -Ev "^(labpy|latest)")
    if [ -z "$images" ]; then
        printf "✘  No images found to backup.\n"
        return 1
    fi

    if [ ! -d "$INSTALL_DIR" ]; then
        printf "➜ Cloning server-setup repository...   "
        git clone "$REPO_BACKUP_URL" "$INSTALL_DIR"
        printf "✔\n"
    fi

    mkdir -p "$INSTALL_DIR/local"
    echo "$images" > "$INSTALL_DIR/local/images-docker.txt"
    printf "✔\n"
}