#!/bin/bash

# =============================================================================
# QuickSecure Developer Setup - Installer
# Installs everything in the Brewfile. Best-effort: if one item fails, it keeps
# going and you can just re-run. Safe to run more than once.
# =============================================================================

cd "$(dirname "$0")" || exit 1

if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew not found. Install it first (see README step 2), then re-run." >&2
    exit 1
fi

echo "==> Installing QuickSecure developer tools from the Brewfile..."
echo ""

# brew bundle already continues past individual failures and prints a summary.
# The trailing '|| true' means this script never hard-fails — just re-run it.
brew bundle install --file=Brewfile --no-upgrade || true

echo ""
echo "==> Done. Anything that didn't install is listed above — just re-run ./install.sh."
echo "    Next: run ./setup.sh, then see the README for Node and git config."
