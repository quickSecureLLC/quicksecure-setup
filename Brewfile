# =============================================================================
# Developer Setup - Brewfile
# =============================================================================
# Install everything with: ./install.sh   (installs only what's missing)
# =============================================================================

# -----------------------------------------------------------------------------
# CLI Tools
# -----------------------------------------------------------------------------
brew "git"
brew "gh"                   # GitHub CLI
brew "nvm"                  # Node Version Manager (owns Node — see README)
brew "python@3.12"
brew "jq"                   # JSON processor
brew "wget"
brew "htop"
brew "tree"
brew "ripgrep"              # Fast grep (rg)
brew "fd"                   # Fast find
brew "fzf"                  # Fuzzy finder
cask "claude-code"         # Anthropic's Claude Code CLI

# Cloud / Infrastructure
brew "awscli"              # aws sso login, ECS, RDS, ElastiCache access
brew "libpq"               # psql client for RDS/Postgres (keg-only — setup.sh adds to PATH)
brew "redis"               # redis-cli for ElastiCache

# Mobile / Media
brew "watchman"            # React Native file watcher (RN expects it)
brew "ffmpeg"              # camera/RTSP/NVR and weapon-detection video work

# -----------------------------------------------------------------------------
# Browsers
# -----------------------------------------------------------------------------
cask "google-chrome"

# -----------------------------------------------------------------------------
# Communication
# -----------------------------------------------------------------------------
cask "slack"
cask "zoom"

# -----------------------------------------------------------------------------
# Development Tools
# -----------------------------------------------------------------------------
cask "cursor"
cask "visual-studio-code"
cask "warp"
cask "docker"
cask "postman"
cask "ngrok"                # Secure tunnels to localhost
cask "session-manager-plugin"  # aws ecs execute-command into Fargate

# -----------------------------------------------------------------------------
# Design
# -----------------------------------------------------------------------------
cask "figma"

# -----------------------------------------------------------------------------
# Productivity
# -----------------------------------------------------------------------------
cask "linear-linear"
cask "notion"
cask "rectangle"            # Window management

# -----------------------------------------------------------------------------
# Entertainment
# -----------------------------------------------------------------------------
cask "spotify"

# -----------------------------------------------------------------------------
# Optional: VS Code Extensions (uncomment if using VS Code)
# -----------------------------------------------------------------------------
# vscode "esbenp.prettier-vscode"
# vscode "dbaeumer.vscode-eslint"
# vscode "eamodio.gitlens"
