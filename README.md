# Developer Machine Setup

Quick setup for new team members to get their Mac ready for development.

> **Requirements:** macOS on Apple Silicon (M1 or later). The Brewfile casks, `setup.sh` (`defaults`/`killall Finder`), and the `/opt/homebrew` paths are macOS-specific and assume Apple Silicon. `setup.sh` will refuse to run on non-macOS and warn on Intel Macs.

## Quick Start

### 1. Install Xcode Command Line Tools

Open Terminal and run:

```bash
xcode-select --install
```

Follow the prompt to complete installation.

### 2. Install Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**Important (Apple Silicon Macs):** After installation, run these commands:

```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### 3. Get This Repo

If your team hosts it in git, clone it:

```bash
mkdir -p ~/code
cd ~/code
git clone <your-team-repo-url> developer-setup
cd developer-setup
```

Or, if you were sent this as a folder/zip, just unzip it and `cd` into it:

```bash
cd ~/Downloads/developer-setup
```

### 4. Install Everything

```bash
./install.sh
```

This installs **only what's missing** and never reinstalls, upgrades, or
overwrites anything already on your Mac. If you installed an app manually
(downloaded it and dragged it into `/Applications`), brew leaves it **completely
untouched** — that item is reported at the end rather than clobbered, and the
rest of the install continues. Nothing you set up by hand gets replaced.

> Prefer the raw command? `brew bundle install --no-upgrade` does the install-only
> part; `./install.sh` adds the platform guard and the skipped-items report.

### 5. Apply Shell & macOS Config

```bash
./setup.sh
```

This wires `nvm` and `psql` (libpq) into your `~/.zshrc` and applies a few
developer-friendly macOS preferences (show hidden files, faster key repeat,
Finder path/status bars). It's safe to re-run — it won't duplicate entries.

**Restart your terminal** afterward so the shell changes take effect.

## Post-Installation

### Configure Git

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@company.com"
git config --global init.defaultBranch main
```

### Install Node

`setup.sh` already added the `nvm` config to your `~/.zshrc`, so after restarting
your terminal just install the LTS release:

```bash
nvm install --lts
```

> **Note:** Node is owned by nvm, not Homebrew. Do **not** `brew install node` — having both causes version conflicts.

### Install Global npm Packages

After Node is installed via nvm:

```bash
npm install -g eas-cli firebase-tools
```

- **eas-cli** — Expo/EAS builds and submits
- **firebase-tools** — Firebase deploys, emulators, functions

### Sign Into Apps

- **Slack** - Join company workspace
- **GitHub** - Run `gh auth login`
- **Docker** - Start Docker Desktop and sign in
- **Linear** - Join team workspace

## What Gets Installed

### Applications

| App | Purpose |
|-----|---------|
| Google Chrome | Browser |
| Slack | Team communication |
| Zoom | Video calls |
| Cursor | AI-powered code editor |
| VS Code | Code editor |
| Warp | Modern terminal |
| Docker | Containers |
| Postman | API testing |
| ngrok | Secure tunnels to localhost |
| session-manager-plugin | `aws ecs execute-command` into Fargate |
| Figma | Design |
| Linear | Project management |
| Notion | Documentation |
| Rectangle | Window management |
| Spotify | Music |

### CLI Tools

| Tool | Purpose |
|------|---------|
| git | Version control |
| gh | GitHub CLI |
| nvm | Node version manager (owns Node) |
| python | Python 3.12 |
| jq | JSON processor |
| wget | File downloader |
| htop | Process viewer |
| tree | Directory tree viewer |
| ripgrep | Fast search |
| fd | Fast find |
| fzf | Fuzzy finder |
| awscli | `aws sso login`, ECS, RDS, ElastiCache access |
| libpq | `psql` client for RDS/Postgres |
| redis | `redis-cli` for ElastiCache |
| watchman | React Native file watcher |
| ffmpeg | Camera/RTSP/NVR and weapon-detection video work |

## Keeping Things Up to Date

`install.sh` deliberately never upgrades anything. To check for and apply
updates later, run:

```bash
./update.sh
```

It refreshes Homebrew's catalog, lists which **Brewfile** items are behind, then
asks `y/N` for **each one** — nothing is upgraded without your explicit yes.
Software not in the Brewfile is ignored, so it won't touch unrelated apps.

## Customization

To add or remove apps, edit the `Brewfile` and re-run:

```bash
./install.sh
```

To see which installed packages are **not** in the Brewfile (review before removing anything):

```bash
brew bundle cleanup --file=Brewfile
```

> ⚠️ Adding `--force` to the command above will **uninstall** everything not listed
> in the Brewfile. Only do this on a machine you want to match the Brewfile exactly.

## Troubleshooting

### App fails to install

Some apps may require manual download from their website. Check:
- [Linear](https://linear.app/download)
- [Cursor](https://cursor.sh)

### Permission issues

If you see permission errors:

```bash
sudo chown -R $(whoami) /opt/homebrew
```

### Homebrew not found after install

Make sure Homebrew is in your PATH:

```bash
eval "$(/opt/homebrew/bin/brew shellenv)"
```
