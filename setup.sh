#!/usr/bin/env bash
# Разворачивает глобальную конфигурацию Claude Code на новой машине.
# Запускать из любой директории: bash setup.sh
set -e

CLAUDE_DIR="$HOME/.claude"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== Claude Code — установка глобальной конфигурации ==="

# 1. Agents
if [[ -d "$CLAUDE_DIR/agents/.git" ]]; then
  echo "→ Обновляю agents..."
  git -C "$CLAUDE_DIR/agents" pull --ff-only
else
  echo "→ Клонирую agents..."
  rm -rf "$CLAUDE_DIR/agents"
  git clone https://github.com/Antthonyyy/claude-agents.git "$CLAUDE_DIR/agents"
fi

# 2. Skills
if [[ -d "$CLAUDE_DIR/skills/.git" ]]; then
  echo "→ Обновляю skills..."
  git -C "$CLAUDE_DIR/skills" pull --ff-only
  git -C "$CLAUDE_DIR/skills" submodule update --init --recursive
else
  echo "→ Клонирую skills..."
  rm -rf "$CLAUDE_DIR/skills"
  git clone --recurse-submodules https://github.com/Antthonyyy/claude-skills.git "$CLAUDE_DIR/skills"
fi

# 3. settings.json
echo "→ Копирую settings.json..."
cp "$SCRIPT_DIR/settings.json" "$CLAUDE_DIR/settings.json"

# 4. Custom commands
echo "→ Копирую commands/..."
mkdir -p "$CLAUDE_DIR/commands"
cp "$SCRIPT_DIR/commands/"* "$CLAUDE_DIR/commands/"

echo ""
echo "=== Готово ==="
echo ""
echo "Плагины нужно установить вручную через Claude Code:"
echo "  /install-plugin playwright"
echo "  /install-plugin github"
echo "  /install-plugin notion"
echo "  /install-plugin linear"
echo "  /install-plugin context7"
echo "  /install-plugin serena"
echo "  /install-plugin telegram"
echo "  /install-plugin gitlab"
echo "  /install-plugin firebase"
echo "  /install-plugin terraform"
echo "  /install-plugin greptile"
echo "  /install-plugin asana"
echo "  /install-plugin laravel-boost"
