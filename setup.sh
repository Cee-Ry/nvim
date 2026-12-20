#!/bin/bash

set -e

GREEN="\033[0;32m"
YELLOW="\033[1;33m"
RED="\033[0;31m"
NC="\033[0m"

info()    { echo -e "${GREEN}[INFO]${NC} $1"; }
warn()    { echo -e "${YELLOW}[WARN]${NC} $1"; }
skip()    { echo -e "${YELLOW}[SKIP]${NC} $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; }

has() { command -v "$1" &>/dev/null; }

echo ""
echo "=== === === === ==="
echo "   Neovim Setup"
echo "=== === === === ==="
echo ""

info "Installing Dependencies..."
if has pip; then
    pip install img2art
elif has dnf; then
    sudo dnf install -y python3-pip
    pip install img2art
fi

info "Installing Clangd..."
if has dnf; then
    sudo dnf install -y clangd 
fi

if has npm; then
    npm install -g bash-language-server typescript typescript-language-server vscode-langservers-extracted
    if has dnf; then
        sudo dnf install -y npm
    fi
fi
