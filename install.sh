#!/bin/bash

# =============================================================================
# Developer Setup - Installer
# Installs ONLY what's missing. Never reinstalls, upgrades, or overwrites
# anything that's already on the machine.
#
# If an app was installed manually (downloaded and dragged into /Applications),
# brew will fail to install that one cask and LEAVE IT UNTOUCHED. That's
# intentional — the failed items are reported at the end, not clobbered.
#
# To manage version updates later, use ./update.sh
# =============================================================================

set -o pipefail

BREWFILE="$(cd "$(dirname "$0")" && pwd)/Brewfile"

# -----------------------------------------------------------------------------
# Platform guard — macOS / Apple Silicon only
# -----------------------------------------------------------------------------

if [ "$(uname -s)" != "Darwin" ]; then
    echo "Error: this setup is for macOS only (detected: $(uname -s))." >&2
    exit 1
fi

if [ "$(uname -m)" != "arm64" ]; then
    echo "Warning: this setup assumes Apple Silicon (arm64); detected '$(uname -m)'." >&2
    echo "Homebrew paths use /opt/homebrew and will be wrong on Intel (/usr/local)." >&2
    echo "Press Enter to continue anyway, or Ctrl-C to abort." >&2
    read -r _
fi

if ! command -v brew >/dev/null 2>&1; then
    echo "Error: Homebrew not found. Install it first (see README), then re-run." >&2
    exit 1
fi

# -----------------------------------------------------------------------------
# Install missing dependencies only.
#   --no-upgrade : don't upgrade already-installed formulae (install-only).
# Casks whose target app already exists (e.g. a manual drag-in) will fail for
# that item and be left exactly as-is. We capture that and report it.
# -----------------------------------------------------------------------------

echo "==> Installing missing dependencies (existing apps are left untouched)..."
echo ""
brew bundle install --no-upgrade --file="$BREWFILE"
status=$?

echo ""
if [ "$status" -eq 0 ]; then
    echo "==> Done. All Brewfile dependencies are installed."
    exit 0
fi

# -----------------------------------------------------------------------------
# Report what brew couldn't satisfy. These are usually apps already present on
# the machine (installed by hand) — deliberately NOT overwritten.
# -----------------------------------------------------------------------------

echo "==> Finished. Some items were not installed by brew."
echo "    These are typically apps already on this Mac (downloaded and dragged"
echo "    into /Applications). They were left untouched — nothing was overwritten."
echo ""
echo "    Items brew still can't satisfy:"
brew bundle check --verbose --file="$BREWFILE" 2>&1 | sed 's/^/      /'
echo ""
echo "    If you WANT brew to manage one of these, delete the existing app first,"
echo "    then re-run ./install.sh. To check/apply version updates, run ./update.sh"
exit 0
