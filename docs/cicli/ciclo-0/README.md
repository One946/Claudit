# Cycle 0 — Setting up the lab company

> A fictional but realistic Italian fintech, with security policies, a Statement of Applicability, cloud infrastructure code and twelve deliberate compliance gaps, so that every AI-assisted compliance tool in this project can be tested against a known answer.

| | |
|---|---|
| Dates | sessions up to 2026-12-08 (start date of the planning session not recorded) |
| Time spent | ~3 h: 1 h planning (estimated by me) + 2 h on skills (from the Diary) |
| Claude features used | skills (project skills, `disable-model-invocation`), `CLAUDE.md` project instructions, a "grilling" skill for planning, `/context` |
| Domain | both: Governance (policies, SoA, NIS2 mapping) and Implementation (Terraform, Kubernetes) |
| Frameworks | ISO/IEC 27001:2022 Annex A (A.5.12, A.5.15, A.5.18, A.5.21, A.8.2, A.8.3, A.8.6, A.8.9, A.8.13, A.8.15, A.8.16, A.8.20, A.8.22, A.8.24, A.8.32), NIS2 Art. 21(2)(b, c, d, e, f, h, i) |

## The problem

Compliance tooling built with AI cannot be tested on a real company: the data is confidential, nothing can be published, and nobody knows the full list of drifts, so recall and precision cannot be measured. I needed a company that is realistic enough to be a fair test, fully publishable, and that has a **known ground truth**: a list of every place where what Governance declares differs from what the infrastructure actually does.

## What I built

**PagaPoco S.p.A.**: an invented Italian payments SaaS (~150 employees), an "important entity" under NIS2 and pursuing ISO 27001 certification, running on GCP (simulated, zero cloud cost).

- **Governance** (`lab/pagapoco/governance/`): 9 Policies (POL-01 … POL-09), a Statement of Applicability extract, a NIS2 Art. 21(2) → Control mapping, an exceptions register.
- **Implementation**:
  - `lab/pagapoco/infra/terraform/`: GCP network, storage, KMS, IAM, logging, Cloud SQL. Never applied: `terraform test` runs against `mock_provider "google"`.
  - `lab/pagapoco/k8s/`: a kind cluster config, 4 workloads (Deployments and a CronJob), Kyverno installed and ready for Rules from Cycle 4.
- **Ground truth** (`eval/scostamenti-noti.md`): 12 seeded drifts (S01–S12, from a bucket without CMEK to a Control declared "Implemented" in the SoA with no matching resource), 5 decoys that look like drifts but are compliant (to measure false positives), and out-of-scope rules (a good tool says "not verifiable"). This file must never be given as input to the tools.
- **Process skills** (`.claude/skills/`): `/diario` (session log), `/resoconto` (this report), `/interrogazione` (end-of-cycle quiz and brainstorming). I reviewed and customised all three with Claude, section by section.

How to run it (Linux or WSL; requires terraform ≥ 1.7, docker, kind, kubectl, helm):

```bash
cd lab/pagapoco
./scripts/check.sh   # terraform validate + test with mocks, optional checkov
./scripts/up.sh      # kind cluster + Kyverno + workloads
./scripts/down.sh    # delete the cluster
```

## Results

| Metric | Value |
|---|---|
| Cycle metric 1: `terraform test` passes | ✅ 4 passed, 0 failed (Terraform 1.17.3) |
| Cycle metric 2: kind cluster starts with Kyverno | ✅ 4 Kyverno controllers ready, 4 workload pods running |
| Cycle metric 3: the two skills work on a trial report | `/resoconto` ✅ (this file) · `/interrogazione` ✅ ([interrogazione.md](./interrogazione.md)) |
| Time saved / new capability | A shared base to experiment on: every following Cycle starts from the same company and is measured against the same ground truth |

## What worked

- Understanding how skills are structured (frontmatter, body loaded only on use, supporting files) and customising them to fit how I want to work. This was the best part of the Cycle.
- Designing the skills together with Claude instead of receiving them ready-made: interview → draft shown before saving → review → test → commit.
- `disable-model-invocation: true`: the skills that must run only on request disappear from Claude's context, verified with `/context`.

## What didn't

No disappointments so far. Limits found while testing:

- The Diary was introduced halfway through the Cycle, so the planning hour is not in it and the time spent is partly an estimate.
- The first run of `/diario` found an unhandled case (an entry with the same date already present); the skill now merges or appends and never deletes content.
- The first commit came only at the end of the Cycle, so the work cannot be reconstructed step by step from git history.
- The lab tools are installed only in WSL, not on Windows: the scripts must be run from a WSL shell.

## Techniques learned

| Technique | Level |
|---|---|
| Writing a project skill (`SKILL.md`, frontmatter, supporting files) | used |
| `disable-model-invocation` to make a skill manual-only | used |
| `CLAUDE.md` as always-loaded project instructions | used |
| Planning by being "grilled" by Claude (grilling skill) | used |
| Inspecting context usage with `/context` | seen |
