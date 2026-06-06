# QuickSecure Developer Setup

New-hire setup to get your Mac ready for development at QuickSecure.

> **Requires:** macOS on Apple Silicon (M1 or later).

## Setup

### 1. Install Xcode Command Line Tools

```bash
xcode-select --install
```

### 2. Install Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### 3. Clone this repo

```bash
git clone https://gitlab.com/quicksecure-dev/quicksecure-setup.git
cd quicksecure-setup
```

### 4. Install the tools and apps

```bash
./install.sh
```

Installs everything in the `Brewfile`. Safe to re-run — it skips anything you
already have and keeps going if something fails.

### 5. Apply shell & macOS config

```bash
./setup.sh
```

Sets up `nvm` and `psql` in your shell plus a few macOS preferences.
**Restart your terminal afterward.**

## After setup

```bash
# Install Node (managed by nvm, not Homebrew)
nvm install --lts

# Global CLIs we use
npm install -g eas-cli firebase-tools

# Set your git identity
git config --global user.name "Your Name"
git config --global user.email "you@quicksecure.us"
```

Then sign in to **Slack**, **Linear**, **GitHub** (`gh auth login`), and start **Docker Desktop**.

## What gets installed

Everything is listed in the [`Brewfile`](./Brewfile). Highlights:

- **CLI:** git, gh, nvm, python, jq, ripgrep, fd, fzf, awscli, libpq (psql), redis, watchman, ffmpeg
- **Apps:** Chrome, Slack, Zoom, Cursor, VS Code, Warp, Docker, Postman, ngrok, Figma, Linear, Notion, Rectangle, Spotify

To add or remove anything, edit the `Brewfile` and re-run `./install.sh`.
