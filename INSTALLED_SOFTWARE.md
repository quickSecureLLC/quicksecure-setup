# Software Installed by `developer-setup`

This document lists **every piece of software** the `quicksecure-setup` repo downloads or installs on a fresh Mac.

Sources: `README.md` (prerequisites + post-install), `Brewfile` (the bulk of installs via `./install.sh`), and `setup.sh` (system configuration only — installs no software).

---

## 1. Prerequisites (installed manually per README, before the Brewfile)

| # | Software | How | Purpose |
|---|----------|-----|---------|
| 1 | **Xcode Command Line Tools** | `xcode-select --install` | Apple's compilers, `git`, headers — required by Homebrew |
| 2 | **Homebrew** | `curl ... install.sh` | macOS package manager used for everything below |

---

## 2. CLI Tools (`brew "..."` formulae)

Installed by `brew bundle install`.

| # | Formula | Purpose |
|---|---------|---------|
| 1 | **git** | Version control |
| 2 | **gh** | GitHub CLI |
| 3 | **nvm** | Node Version Manager (owns Node — `brew node` removed to avoid conflicts) |
| 4 | **python@3.12** | Python 3.12 |
| 5 | **jq** | JSON processor |
| 6 | **wget** | File downloader |
| 7 | **htop** | Interactive process viewer |
| 8 | **tree** | Directory tree viewer |
| 9 | **ripgrep** | Fast grep (`rg`) |
| 10 | **fd** | Fast find |
| 11 | **fzf** | Fuzzy finder |
| 12 | **awscli** | `aws sso login`, ECS, RDS, ElastiCache access |
| 13 | **libpq** | `psql` client for connecting to RDS/Postgres (keg-only — add to PATH) |
| 14 | **redis** | `redis-cli` for ElastiCache |
| 15 | **watchman** | React Native file watcher (RN expects it) |
| 16 | **ffmpeg** | Camera/RTSP/NVR and weapon-detection video work |

---

## 3. Applications (`cask "..."` GUI apps)

Installed by `brew bundle install`.

| # | Cask | App | Category | Purpose |
|---|------|-----|----------|---------|
| 1 | google-chrome | **Google Chrome** | Browser | Web browser |
| 2 | slack | **Slack** | Communication | Team chat |
| 3 | zoom | **Zoom** | Communication | Video calls |
| 4 | cursor | **Cursor** | Development | AI-powered code editor |
| 5 | visual-studio-code | **Visual Studio Code** | Development | Code editor |
| 6 | warp | **Warp** | Development | Modern terminal |
| 7 | docker | **Docker** (Desktop) | Development | Containers |
| 8 | postman | **Postman** | Development | API testing |
| 9 | ngrok | **ngrok** | Development | Secure tunnels to localhost |
| 10 | session-manager-plugin | **AWS Session Manager Plugin** | Development | `aws ecs execute-command` into Fargate |
| 11 | figma | **Figma** | Design | Design tool |
| 12 | linear-linear | **Linear** | Productivity | Project management |
| 13 | notion | **Notion** | Productivity | Documentation |
| 14 | rectangle | **Rectangle** | Productivity | Window management |
| 15 | spotify | **Spotify** | Entertainment | Music |

---

## 4. Post-Installation Software (README instructions)

| # | Software | How | Notes |
|---|----------|-----|-------|
| 1 | **Node.js (LTS)** | `nvm install --lts` | Installed via nvm after shell config |
| 2 | **eas-cli** | `npm install -g eas-cli` | Expo/EAS builds and submits |
| 3 | **firebase-tools** | `npm install -g firebase-tools` | Firebase deploys, emulators, functions |

---

## 5. Optional / Not Installed by Default

These appear in the repo but are **commented out**, so they are *not* installed unless a user un-comments them in the `Brewfile`.

| # | VS Code Extension | Purpose |
|---|-------------------|---------|
| 1 | `esbenp.prettier-vscode` | Prettier formatter |
| 2 | `dbaeumer.vscode-eslint` | ESLint |
| 3 | `eamodio.gitlens` | GitLens |

---

## Summary Counts

| Category | Count |
|----------|------:|
| Prerequisites | 2 |
| CLI tools (formulae) | 16 |
| Applications (casks) | 15 |
| Post-install (Node LTS + 2 npm globals) | 3 |
| **Total installed by default** | **36** |
| Optional (commented VS Code extensions) | 3 |

---

## Scripts in this repo

| Script | What it does | Installs software? |
|--------|--------------|--------------------|
| `install.sh` | Installs only the missing Brewfile items; never overwrites apps you installed manually (reports them instead). | Yes — the Brewfile |
| `update.sh` | Lists which Brewfile items are outdated and asks `y/N` to upgrade each. | Upgrades only on confirmation |
| `setup.sh` | Adjusts macOS Finder/keyboard prefs and adds `nvm` + `libpq` (psql) to `~/.zshrc`. | No — config only |
