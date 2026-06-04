# Claude Agents

A curated collection of Claude Code agents organized by purpose. Each agent folder is self-contained with an orchestrator, sub-agents, and a one-command installer.

## Available Agent Packs

| Agent Pack | Purpose | Agents |
|------------|---------|--------|
| [Data Quality Reviewer](./Agents/Data-Quality-Reviewer/) | End-to-end dataset quality review for analytics and ML | 9 agents |

---

## How to Install an Agent Pack

Every pack ships with installers for Windows and macOS/Linux. Click the pack name above to go to its README and use the one-click install command.

---

## Repository Structure

```
Claude-Agents/
└── Agents/
    └── Data-Quality-Reviewer/
        ├── README.md                        ← Pack readme with install instructions
        ├── install.ps1                      ← Windows installer
        ├── install.sh                       ← macOS / Linux installer
        ├── data-quality-reviewer.md         ← Orchestrator agent
        └── sub-agents/
            ├── missing-data-handler.md
            ├── data-type-consistency-checker.md
            ├── outlier-detector.md
            ├── duplicate-record-handler.md
            ├── distribution-analyzer.md
            ├── schema-validator.md
            ├── business-rules-validator.md
            └── feature-intelligence-analyst.md
```

---

## Contributing

To add a new agent pack, create a folder under `Agents/` following the same structure: orchestrator at the root, sub-agents in a `sub-agents/` subfolder, and both `install.ps1` and `install.sh` installers. Open a PR with a description of what the pack does.
