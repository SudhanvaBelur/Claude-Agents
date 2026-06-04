# Data Quality Reviewer — Claude Code Agent Installer
# Run this script in PowerShell to install all agents into your .claude/agents folder.
# Usage: irm https://raw.githubusercontent.com/SudhanvaBelur/Claude-Agents/main/Agents/Data-Quality-Reviewer/install.ps1 | iex

$ErrorActionPreference = "Stop"

$BASE_URL  = "https://raw.githubusercontent.com/SudhanvaBelur/Claude-Agents/main/Agents/Data-Quality-Reviewer"
$AGENT_DIR = Join-Path $HOME ".claude\agents"

$AGENTS = @(
    "data-quality-reviewer.md"
)

$SUB_AGENTS = @(
    "missing-data-handler.md"
    "data-type-consistency-checker.md"
    "outlier-detector.md"
    "duplicate-record-handler.md"
    "distribution-analyzer.md"
    "schema-validator.md"
    "business-rules-validator.md"
    "feature-intelligence-analyst.md"
)

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  Data Quality Reviewer — Claude Agent Installer  " -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# Create target directory if it doesn't exist
if (-not (Test-Path $AGENT_DIR)) {
    New-Item -ItemType Directory -Path $AGENT_DIR -Force | Out-Null
    Write-Host "[+] Created directory: $AGENT_DIR" -ForegroundColor Green
} else {
    Write-Host "[✓] Agent directory exists: $AGENT_DIR" -ForegroundColor Green
}

Write-Host ""
Write-Host "Downloading orchestrator agent..." -ForegroundColor Yellow

foreach ($file in $AGENTS) {
    $url    = "$BASE_URL/$file"
    $target = Join-Path $AGENT_DIR $file
    Write-Host "  -> $file"
    Invoke-WebRequest -Uri $url -OutFile $target -UseBasicParsing
}

Write-Host ""
Write-Host "Downloading sub-agents..." -ForegroundColor Yellow

foreach ($file in $SUB_AGENTS) {
    $url    = "$BASE_URL/sub-agents/$file"
    $target = Join-Path $AGENT_DIR $file
    Write-Host "  -> $file"
    Invoke-WebRequest -Uri $url -OutFile $target -UseBasicParsing
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  Installation complete!  9 agents installed.     " -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Installed to: $AGENT_DIR" -ForegroundColor White
Write-Host ""
Write-Host "Agents ready to use in Claude Code:" -ForegroundColor White
Write-Host "  - data-quality-reviewer      (orchestrator)" -ForegroundColor White
Write-Host "  - missing-data-handler" -ForegroundColor Gray
Write-Host "  - data-type-consistency-checker" -ForegroundColor Gray
Write-Host "  - outlier-detector" -ForegroundColor Gray
Write-Host "  - duplicate-record-handler" -ForegroundColor Gray
Write-Host "  - distribution-analyzer" -ForegroundColor Gray
Write-Host "  - schema-validator" -ForegroundColor Gray
Write-Host "  - business-rules-validator" -ForegroundColor Gray
Write-Host "  - feature-intelligence-analyst" -ForegroundColor Gray
Write-Host ""
Write-Host "Open Claude Code and use /agents to see them." -ForegroundColor Cyan
Write-Host ""
