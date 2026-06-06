#!/bin/bash

# =============================================================================
# Optional: Additional setup beyond Homebrew
# Run after: brew bundle install
# =============================================================================

set -e

# -----------------------------------------------------------------------------
# Platform guard — this script is macOS / Apple Silicon only
# -----------------------------------------------------------------------------

if [ "$(uname -s)" != "Darwin" ]; then
    echo "Error: this setup is for macOS only (detected: $(uname -s))." >&2
    exit 1
fi

if [ "$(uname -m)" != "arm64" ]; then
    echo "Warning: this setup assumes Apple Silicon (arm64); detected '$(uname -m)'." >&2
    echo "Homebrew paths in setup.sh / README use /opt/homebrew and will be wrong on Intel (/usr/local)." >&2
    echo "Press Enter to continue anyway, or Ctrl-C to abort." >&2
    read -r _
fi

echo "Configuring additional settings..."

# -----------------------------------------------------------------------------
# macOS Developer-Friendly Preferences
# -----------------------------------------------------------------------------

# Show hidden files in Finder
defaults write com.apple.finder AppleShowAllFiles -bool true

# Show path bar in Finder
defaults write com.apple.finder ShowPathbar -bool true

# Show status bar in Finder
defaults write com.apple.finder ShowStatusBar -bool true

# Disable press-and-hold for keys in favor of key repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Fast key repeat rate
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Restart Finder to apply changes
killall Finder 2>/dev/null || true

# -----------------------------------------------------------------------------
# Setup NVM in shell config
# -----------------------------------------------------------------------------

if ! grep -q "NVM_DIR" ~/.zshrc 2>/dev/null; then
    cat >> ~/.zshrc << 'EOF'

# NVM Configuration
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
EOF
    echo "NVM configuration added to ~/.zshrc"
fi

# -----------------------------------------------------------------------------
# Put libpq's psql on PATH (libpq is keg-only, so it isn't linked by default)
# -----------------------------------------------------------------------------

if ! grep -q "opt/libpq/bin" ~/.zshrc 2>/dev/null; then
    cat >> ~/.zshrc << 'EOF'

# libpq (psql client) — keg-only, add to PATH
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
EOF
    echo "libpq (psql) added to PATH in ~/.zshrc"
fi

echo ""
echo "Setup complete!"
echo "Please restart your terminal for all changes to take effect."
