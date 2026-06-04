#!/usr/bin/env bash
# Data Quality Reviewer — Claude Code Agent Installer (macOS / Linux)
# Usage: bash <(curl -fsSL https://raw.githubusercontent.com/SudhanvaBelur/Claude-Agents/main/Agents/Data-Quality-Reviewer/install.sh)

set -euo pipefail

BASE_URL="https://raw.githubusercontent.com/SudhanvaBelur/Claude-Agents/main/Agents/Data-Quality-Reviewer"
AGENT_DIR="$HOME/.claude/agents"

AGENTS=(
  "data-quality-reviewer.md"
)

SUB_AGENTS=(
  "missing-data-handler.md"
  "data-type-consistency-checker.md"
  "outlier-detector.md"
  "duplicate-record-handler.md"
  "distribution-analyzer.md"
  "schema-validator.md"
  "business-rules-validator.md"
  "feature-intelligence-analyst.md"
)

echo ""
echo "=================================================="
echo "  Data Quality Reviewer — Claude Agent Installer  "
echo "=================================================="
echo ""

mkdir -p "$AGENT_DIR"
echo "[✓] Agent directory ready: $AGENT_DIR"
echo ""

echo "Downloading orchestrator agent..."
for file in "${AGENTS[@]}"; do
  echo "  -> $file"
  curl -fsSL "$BASE_URL/$file" -o "$AGENT_DIR/$file"
done

echo ""
echo "Downloading sub-agents..."
for file in "${SUB_AGENTS[@]}"; do
  echo "  -> $file"
  curl -fsSL "$BASE_URL/sub-agents/$file" -o "$AGENT_DIR/$file"
done

echo ""
echo "=================================================="
echo "  Installation complete!  9 agents installed.     "
echo "=================================================="
echo ""
echo "Installed to: $AGENT_DIR"
echo ""
echo "Agents ready to use in Claude Code:"
echo "  - data-quality-reviewer      (orchestrator)"
echo "  - missing-data-handler"
echo "  - data-type-consistency-checker"
echo "  - outlier-detector"
echo "  - duplicate-record-handler"
echo "  - distribution-analyzer"
echo "  - schema-validator"
echo "  - business-rules-validator"
echo "  - feature-intelligence-analyst"
echo ""
echo "Open Claude Code and use /agents to see them."
echo ""
