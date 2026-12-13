# Claudit

**Claude + audit.** A 13-week, hands-on exploration of under-used Claude capabilities (subagents, hooks, scheduled agents, MCP servers, multi-agent workflows), applied where security **governance** (ISO/IEC 27001, NIS2) meets security **implementation** (Terraform, Kubernetes, DevSecOps).

Everything runs against **PagaPoco S.p.A.**, a fictional Italian fintech with policies, an Annex A Statement of Applicability, GCP Terraform and Kubernetes workloads. The lab costs **zero**: Terraform is tested with mock providers and Kubernetes runs on kind.

## Cycles

| # | Experiment | Claude features | Status |
|---|---|---|---|
| 0 | Lab setup + learning loop skills | skills | 🚧 lab verified, write-up pending |
| 1 | Policy ↔ code drift detector | subagents, skills | ⏳ |
| 2 | The Guardian: block non-compliant changes while coding | hooks, plugins | ⏳ |
| 3 | Evidence collector with audit dashboard | scheduled agents, artifacts | ⏳ |
| 4 | Compliance MCP server + Kyverno rules | MCP, generate-test-fix loops | ⏳ |
| 5 | Mock auditor | agent design, multi-agent workflows | ⏳ |
| 6 | Bringing it to work | — | ⏳ |

Each cycle ends with a write-up in [`docs/cicli/`](docs/cicli/).

## Layout

```
lab/pagapoco/        the fictional company (governance + infra)
eval/                ground truth for measuring the tools; never fed to them
docs/cicli/          one write-up per cycle
docs/techniques.md   Claude techniques learned, with level
.claude/skills/      /resoconto and /interrogazione: the learning loop
GLOSSARY.md          the project's vocabulary
ROADMAP.md           the plan
BACKLOG.md           ideas not yet scheduled
```

## Prerequisites

Terraform ≥ 1.7 · Docker · kind · kubectl · helm · kyverno CLI · Claude Code. Optional: checkov.
