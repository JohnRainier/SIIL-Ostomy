#!/bin/bash
set -euo pipefail

# Only needed in Claude Code on the web (remote containers are ephemeral)
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install Grok CLI so it's available in the terminal every session
if ! command -v grok >/dev/null 2>&1; then
  npm install -g @vibe-kit/grok-cli
fi

grok --version
