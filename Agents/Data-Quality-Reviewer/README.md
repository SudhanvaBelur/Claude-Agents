# Data Quality Reviewer — Claude Code Agent Pack

A complete multi-agent system for reviewing dataset quality for analytics and machine learning. One orchestrator coordinates 8 specialist sub-agents, each covering a distinct quality dimension.

---

## One-Click Install

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/SudhanvaBelur/Claude-Agents/main/Agents/Data-Quality-Reviewer/install.ps1 | iex
```

### macOS / Linux

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/SudhanvaBelur/Claude-Agents/main/Agents/Data-Quality-Reviewer/install.sh)
```

The installer downloads all 9 agent files directly into your `~/.claude/agents/` folder. No manual steps needed. After it completes, open Claude Code — the agents are immediately available via `/agents`.

---

## What Gets Installed

```
~/.claude/agents/
├── data-quality-reviewer.md          ← Orchestrator (start here)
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

## Agent Overview

### Orchestrator

| Agent | Role |
|-------|------|
| `data-quality-reviewer` | Accepts a dataset, builds a full context block (schema, domain, use case, business rules), dispatches sub-agents in parallel, applies a weighted quality score, and synthesizes the final report with ML readiness verdict. |

### Sub-Agents

| Agent | Quality Dimension | Key Outputs |
|-------|------------------|-------------|
| `missing-data-handler` | Completeness | Null/sentinel census · MCAR/MAR/MNAR classification · imputation strategy per column |
| `data-type-consistency-checker` | Type Consistency | Mixed-type detection · format chaos · encoding corruption · boolean inconsistency |
| `outlier-detector` | Outlier Health | Z-score & IQR outliers · ERROR vs SUSPICIOUS vs LEGITIMATE classification · winsorize/transform recommendations |
| `duplicate-record-handler` | Uniqueness | Exact, near, key, temporal duplicates · root cause · ML train/test leakage risk |
| `distribution-analyzer` | Distribution Health | Skewness · class imbalance · zero-variance columns · high-correlation pairs · drift detection |
| `schema-validator` | Schema Validity | Contract compliance · naming conventions · PK integrity · referential integrity · PII detection |
| `business-rules-validator` | Domain Compliance | Explicit & inferred rules · cross-column constraints · temporal ordering · controlled vocabulary |
| `feature-intelligence-analyst` | Feature Intelligence | Target vs feature classification · leakage detection · encoding recommendations · feature importance ranking |

---

## How to Use

### Full Dataset Review

In Claude Code, invoke the orchestrator and point it at your data:

```
Use the data-quality-reviewer agent.
Review this dataset: /path/to/my_data.csv
Domain: e-commerce
Use case: ML training — predict customer churn
Business rules: order_date must be before ship_date; revenue must be >= 0
```

The orchestrator will:
1. Load and inspect the dataset
2. Build a dataset context block
3. Dispatch relevant sub-agents in parallel
4. Return a scored `DATA QUALITY REPORT` with an ML readiness verdict

### Direct Sub-Agent Use

You can invoke any sub-agent directly for focused analysis:

```
Use the feature-intelligence-analyst agent.
Dataset: /path/to/data.csv
[No problem statement — agent will ask you for one]
```

```
Use the outlier-detector agent.
Dataset context:
  Name: sales_2024.csv
  Domain: retail
  Use case: analytics
  Schema: revenue (float), quantity (int), discount_pct (float)
```

### Feature Selection Only

```
Use the feature-intelligence-analyst agent.
Dataset: /path/to/customer_data.csv
Problem: Predict whether a customer will churn in the next 30 days.
Task type: Binary classification.
One row = one customer.
```

---

## Quality Score

The orchestrator computes a weighted score (0–100):

| Dimension | Weight |
|-----------|--------|
| Completeness | 20% |
| Business Rules | 20% |
| Type Consistency | 15% |
| Uniqueness | 15% |
| Outlier Health | 10% |
| Schema Validity | 10% |
| Distribution Health | 10% |

**≥ 80** → READY &nbsp;|&nbsp; **60–79** → NEEDS CLEANING &nbsp;|&nbsp; **< 60** → NOT READY

---

## Requirements

- [Claude Code](https://claude.ai/code) installed and authenticated
- The agents use `Read`, `Write`, `Edit`, `Bash`, `Glob`, `Grep`, and `Agent` tools — ensure your Claude Code session has these permissions enabled

---

## Manual Install (Alternative)

If you prefer to install files individually, download any `.md` file from this folder and place it in `~/.claude/agents/`. The orchestrator (`data-quality-reviewer.md`) and all sub-agent files must all be present in the same `agents/` directory.
