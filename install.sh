#!/bin/bash
# Makes the kit's skills and conventions available to Claude Code, on a computer or a cloud VM.
# Safe to run again.
set -euo pipefail

kit="$(cd "$(dirname "$0")" && pwd)"
claude="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

mkdir -p "$claude/skills"
for skill in "$kit"/skills/*/; do
    skill="${skill%/}"
    link="$claude/skills/$(basename "$skill")"
    if [ -e "$link" ] && [ ! -L "$link" ]; then
        echo "Skipped $link: it is not a link. Move it and run this again."
        continue
    fi
    ln -sfn "$skill" "$link"
    echo "Linked $link"
done

import="@$kit/conventions.md"
if ! grep -qsF -e "AshKit/conventions.md" -e "$import" "$claude/CLAUDE.md"; then
    printf '\n%s\n' "$import" >> "$claude/CLAUDE.md"
    echo "Added the conventions to $claude/CLAUDE.md"
fi

if ! command -v playwright-cli >/dev/null; then
    npm install -g @playwright/cli || echo "playwright-cli is not installed; browser checks need it."
fi
