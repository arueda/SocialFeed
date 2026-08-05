#!/usr/bin/env bash
#
# setup-env.sh — bootstrap local dev environment for SocialFeed (macOS).
# Works under bash and zsh.
#
# Checks for mise (installing it if missing) and uses it to install/verify
# tuist per the version pinned in mise.toml.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
success() { printf '\033[1;32m✔\033[0m %s\n' "$*"; }
error() { printf '\033[1;31m✘\033[0m %s\n' "$*" >&2; }

if [[ "$(uname -s)" != "Darwin" ]]; then
  error "This script is intended for macOS only."
  exit 1
fi

# --- Homebrew (informational only — this script will not install it) ----

if command -v brew >/dev/null 2>&1; then
  success "Homebrew is already installed ($(brew --version | head -n1))"
else
  info "Homebrew not found. It's not required, but recommended: https://brew.sh"
fi

# --- mise -------------------------------------------------------------

if command -v mise >/dev/null 2>&1; then
  success "mise is already installed ($(mise --version))"
else
  info "mise not found, installing..."
  if command -v brew >/dev/null 2>&1; then
    brew install mise
  else
    curl -fsSL https://mise.run | sh
    export PATH="${HOME}/.local/bin:${PATH}"
  fi

  if ! command -v mise >/dev/null 2>&1; then
    error "mise installation failed. Install it manually: https://mise.jdx.dev/getting-started.html"
    exit 1
  fi
  success "mise installed ($(mise --version))"
fi

# Make sure mise's shims/tools are on PATH for the rest of this script.
eval "$(mise activate bash --shims 2>/dev/null || mise activate zsh --shims 2>/dev/null)"

# --- tuist (via mise) ---------------------------------------------------

info "Installing project tools from mise.toml..."
(cd "${REPO_ROOT}" && mise install)

if command -v tuist >/dev/null 2>&1; then
  success "tuist is available ($(tuist version))"
else
  error "tuist still not found after 'mise install'. Check mise.toml and your mise setup."
  exit 1
fi

success "Environment setup complete."
