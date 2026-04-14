#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HERMES_REPO="$REPO_ROOT/hermes-agent"
STATE_DIR="$REPO_ROOT/.state"
VENV_DIR="$STATE_DIR/venv"
HERMES_HOME="$STATE_DIR/hermes-home"
TEMPLATE_DIR="$REPO_ROOT/runtime/hermes-home-template"

git -C "$REPO_ROOT" submodule update --init --recursive -- hermes-agent

mkdir -p "$STATE_DIR" "$HERMES_HOME" "$HERMES_HOME/memories"

if [ ! -x "$VENV_DIR/bin/python" ]; then
  python3 -m venv "$VENV_DIR"
fi

"$VENV_DIR/bin/python" -m pip install --upgrade pip setuptools wheel
"$VENV_DIR/bin/python" -m pip install -e "$HERMES_REPO"

[ -f "$HERMES_HOME/config.yaml" ] || cp "$TEMPLATE_DIR/config.yaml" "$HERMES_HOME/config.yaml"
[ -f "$HERMES_HOME/.env" ] || cp "$TEMPLATE_DIR/.env.example" "$HERMES_HOME/.env"
[ -f "$HERMES_HOME/memories/MEMORY.md" ] || cp "$TEMPLATE_DIR/memories/MEMORY.md" "$HERMES_HOME/memories/MEMORY.md"

echo "Bootstrap complete."
echo "Repo root:     $REPO_ROOT"
echo "Hermes repo:   $HERMES_REPO"
echo "Venv:          $VENV_DIR"
echo "HERMES_HOME:   $HERMES_HOME"
