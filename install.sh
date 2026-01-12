#!/bin/bash

set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_SOURCE="$DOTFILES_DIR/.claude"
CLAUDE_TARGET="$HOME/.claude"

echo "Claude Code Dotfiles Installer"
echo "=============================="
echo ""

# Check if source exists
if [ ! -d "$CLAUDE_SOURCE" ]; then
    echo "Error: .claude directory not found in $DOTFILES_DIR"
    exit 1
fi

# Handle existing .claude
if [ -e "$CLAUDE_TARGET" ]; then
    if [ -L "$CLAUDE_TARGET" ]; then
        CURRENT_LINK=$(readlink "$CLAUDE_TARGET")
        if [ "$CURRENT_LINK" = "$CLAUDE_SOURCE" ]; then
            echo "Already installed. Symlink is up to date."
            exit 0
        fi
        echo "Removing existing symlink: $CLAUDE_TARGET -> $CURRENT_LINK"
        rm "$CLAUDE_TARGET"
    else
        BACKUP="$CLAUDE_TARGET.backup.$(date +%Y%m%d_%H%M%S)"
        echo "Backing up existing .claude to $BACKUP"
        mv "$CLAUDE_TARGET" "$BACKUP"
    fi
fi

# Create symlink
ln -s "$CLAUDE_SOURCE" "$CLAUDE_TARGET"
echo ""
echo "Created symlink: $CLAUDE_TARGET -> $CLAUDE_SOURCE"
echo ""
echo "Installation complete!"
