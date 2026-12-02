#!/bin/bash
# Script d'installation de l'environnement cloud Claude Code de Landry.
# A coller dans : claude.ai/code > environnement cloud > Setup script.
# Il copie CLAUDE.md, les agents et les skills de ce repo dans ~/.claude
# avant le demarrage de Claude Code. Il ne fait jamais echouer la session.
# Version : 1 (changer ce numero force la reconstruction du cache)

REPO="https://github.com/Elssy22/claude-config.git"
TMP="$(mktemp -d)"
LOG="/tmp/claude-config.log"

if git clone --depth 1 "$REPO" "$TMP/cfg" >"$LOG" 2>&1; then
  mkdir -p "$HOME/.claude/agents" "$HOME/.claude/skills"
  cp "$TMP/cfg/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
  cp -R "$TMP/cfg/agents/." "$HOME/.claude/agents/"
  cp -R "$TMP/cfg/skills/." "$HOME/.claude/skills/"
  echo "claude-config : installe ($(ls "$HOME/.claude/agents" | wc -l) agents, $(ls "$HOME/.claude/skills" | wc -l) skills)" | tee -a "$LOG"
else
  echo "claude-config : clonage impossible, voir $LOG" | tee -a "$LOG"
fi

rm -rf "$TMP"
exit 0
