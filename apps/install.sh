#!/bin/bash
set -e

echo "Installing dev productivity apps via Homebrew..."

brew install --cask \
    ghostty \
    rectangle \
    docker \
    spotify \

echo "Apps installed successfully!"
