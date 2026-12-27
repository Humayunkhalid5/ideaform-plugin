#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="$SCRIPT_DIR/skills/ideaform"

echo "Installing IdeaForm skill across detected AI coding agents..."

# 1. Open Agent Skills standard (~/.agents/skills/ideaform) - Cursor, Codex, Antigravity, Gemini CLI, OpenCode
mkdir -p "$HOME/.agents/skills/ideaform"
cp -r "$SKILL_SRC/"* "$HOME/.agents/skills/ideaform/"
echo "Installed to ~/.agents/skills/ideaform (Codex, Cursor, Antigravity, Gemini CLI, OpenCode)"

# 2. Claude Code (~/.claude/skills/ideaform)
mkdir -p "$HOME/.claude/skills/ideaform"
cp -r "$SKILL_SRC/"* "$HOME/.claude/skills/ideaform/"
echo "Installed to ~/.claude/skills/ideaform (Claude Code)"

# 3. Cursor global skills (~/.cursor/skills/ideaform)
mkdir -p "$HOME/.cursor/skills/ideaform"
cp -r "$SKILL_SRC/"* "$HOME/.cursor/skills/ideaform/"
echo "Installed to ~/.cursor/skills/ideaform (Cursor)"

# 4. Windsurf global skills (~/.codeium/windsurf/skills/ideaform)
mkdir -p "$HOME/.codeium/windsurf/skills/ideaform"
cp -r "$SKILL_SRC/"* "$HOME/.codeium/windsurf/skills/ideaform/"
echo "Installed to ~/.codeium/windsurf/skills/ideaform (Windsurf)"

echo "Done! IdeaForm is now globally available across your AI agents."
