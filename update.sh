#!/bin/bash

# =============================================================================
# Developer Setup - Updater
# Reports which Brewfile items are behind, then asks y/N to upgrade EACH one.
# Nothing is upgraded without your explicit "y". Items not in the Brewfile are
# ignored, so this won't touch unrelated software on your machine.
# =============================================================================

set -o pipefail

BREWFILE="$(cd "$(dirname "$0")" && pwd)/Brewfile"

# -----------------------------------------------------------------------------
# Platform guard
# -----------------------------------------------------------------------------

if [ "$(uname -s)" != "Darwin" ]; then
    echo "Error: this is for macOS only (detected: $(uname -s))." >&2
    exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
    echo "Error: Homebrew not found. Install it first (see README)." >&2
    exit 1
fi

# -----------------------------------------------------------------------------
# Refresh Homebrew's catalog so "outdated" is accurate (read-only; upgrades
# nothing on its own).
# -----------------------------------------------------------------------------

echo "==> Refreshing Homebrew catalog (brew update)..."
brew update >/dev/null 2>&1 || echo "    (brew update had warnings; continuing)"

# Names that are currently outdated, one per line.
outdated_formulae="$(brew outdated --formula --quiet 2>/dev/null)"
outdated_casks="$(brew outdated --cask --quiet 2>/dev/null)"

# -----------------------------------------------------------------------------
# Intersect outdated lists with what the Brewfile actually declares.
# (macOS ships bash 3.2 — no mapfile; build arrays with a read loop.)
# -----------------------------------------------------------------------------

of=()   # outdated formulae that are in the Brewfile
while read -r f; do
    [ -z "$f" ] && continue
    if printf '%s\n' "$outdated_formulae" | grep -qx "$f"; then
        of+=("$f")
    fi
done < <(grep -E '^[[:space:]]*brew ' "$BREWFILE" | sed -E 's/.*"([^"]+)".*/\1/')

oc=()   # outdated casks that are in the Brewfile
while read -r c; do
    [ -z "$c" ] && continue
    if printf '%s\n' "$outdated_casks" | grep -qx "$c"; then
        oc+=("$c")
    fi
done < <(grep -E '^[[:space:]]*cask ' "$BREWFILE" | sed -E 's/.*"([^"]+)".*/\1/')

total=$(( ${#of[@]} + ${#oc[@]} ))

if [ "$total" -eq 0 ]; then
    echo "==> Everything in the Brewfile is up to date. Nothing to do."
    exit 0
fi

# -----------------------------------------------------------------------------
# Report
# -----------------------------------------------------------------------------

echo ""
echo "==> $total Brewfile item(s) are behind:"
for f in "${of[@]}"; do echo "      formula  $f"; done
for c in "${oc[@]}"; do echo "      cask     $c"; done
echo ""
echo "    You'll be asked about each one. Answer y to upgrade, anything else to skip."
echo ""

upgraded=()
skipped=()
failed=()

for f in "${of[@]}"; do
    printf '    Upgrade formula "%s"? [y/N] ' "$f"
    read -r ans </dev/tty
    case "$ans" in
        y|Y|yes|YES)
            if brew upgrade --formula "$f"; then
                upgraded+=("$f")
            else
                failed+=("$f")
            fi
            ;;
        *)
            skipped+=("$f")
            ;;
    esac
done

for c in "${oc[@]}"; do
    printf '    Upgrade cask "%s"? [y/N] ' "$c"
    read -r ans </dev/tty
    case "$ans" in
        y|Y|yes|YES)
            if brew upgrade --cask "$c"; then
                upgraded+=("$c")
            else
                failed+=("$c")
            fi
            ;;
        *)
            skipped+=("$c")
            ;;
    esac
done

# -----------------------------------------------------------------------------
# Summary
# -----------------------------------------------------------------------------

echo ""
echo "==> Summary"
[ "${#upgraded[@]}" -ne 0 ] && echo "    upgraded: ${upgraded[*]}"
[ "${#skipped[@]}"  -ne 0 ] && echo "    skipped:  ${skipped[*]}"
[ "${#failed[@]}"   -ne 0 ] && echo "    failed:   ${failed[*]}"
echo "    done."
