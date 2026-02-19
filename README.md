# Git-Managed Obsidian Vault — Adaptable Template

**Version:** 1.1 | **Purpose:** Reusable git workflow for any Obsidian vault project

> Fork this template for each new vault. Fill in the blanks, delete what doesn't apply.

---

## 1. Vault Identity

| Field | Value |
|---|---|
| **Project Name** | _[your project]_ |
| **Vault Path** | _[/path/to/vault]_ |
| **Remote** | _[github.com/org/repo]_ |
| **Owner(s)** | _[who manages this vault]_ |
| **AI Agent** | _[name, if applicable]_ |

---

## 2. YAML Frontmatter Standard

Every note in the vault should include YAML frontmatter between `---` fences at the top of the file. This makes notes machine-readable, queryable (via Dataview or scripts), and self-documenting.

### Core Fields (all note types)

```yaml
---
title: Note Title
created: 2026-02-19
updated: 2026-02-19
type: reference          # see type list below
status: active           # see status list below
tags: [tag1, tag2]
---
```

### Field Definitions

| Field | Required | Description |
|---|---|---|
| `title` | Yes | Human-readable note title |
| `created` | Yes | Date created (YYYY-MM-DD) |
| `updated` | Yes | Date last meaningfully updated |
| `type` | Yes | Note type — determines which extra fields apply |
| `status` | Yes | Lifecycle stage of this note |
| `tags` | Recommended | Array of topic tags for cross-cutting queries |

### Note Types

Choose the type that best fits the note's purpose. Each type has optional extra fields.

| Type | Use For | Extra Fields |
|---|---|---|
| `reference` | Research findings, distilled knowledge | `source`, `confidence` |
| `decision` | Decisions made with context | `decided_by`, `revisit_date` |
| `project` | Project overviews and trackers | `branch`, `phase`, `owner` |
| `process` | Repeatable procedures, SOPs | `frequency`, `last_run` |
| `log` | Daily logs, meeting notes, records | `participants` |
| `person` | Contact/people profiles | `role`, `org`, `contact` |
| `financial` | Budgets, receipts, invoices | `amount`, `currency`, `vendor` |
| `draft` | Work-in-progress writing | `branch`, `target_date`, `audience` |
| `index` | MOCs, dashboards, navigation | _(none — keep lean)_ |
| `archive` | Retired content preserved for reference | `archived_date`, `archive_reason` |

### Status Values

| Status | Meaning |
|---|---|
| `seed` | Stub or placeholder — needs development |
| `draft` | In progress, not yet reliable |
| `active` | Current, maintained, trustworthy |
| `review` | Flagged for review before promotion/merge |
| `distilled` | Condensed from raw material — final form |
| `archived` | No longer active but preserved |

### Extended Fields by Type

**Research / Reference:**
```yaml
---
title: LLM Context Window Comparison
created: 2026-02-19
updated: 2026-02-19
type: reference
status: distilled
tags: [llm, context-windows, ai]
source: https://example.com/article
confidence: high         # high | medium | low | unverified
branch: research/llm-context-limits
---
```

**Decision:**
```yaml
---
title: Chose Porkbun for Domain Registration
created: 2026-02-19
updated: 2026-02-19
type: decision
status: active
tags: [infrastructure, domains]
decided_by: [Walt]
revisit_date: 2027-02-19
---
```

**Project:**
```yaml
---
title: Website Redesign
created: 2026-02-19
updated: 2026-02-19
type: project
status: active
tags: [website, design]
branch: project/website-redesign
phase: research          # research | planning | execution | review | complete
owner: Walt
---
```

**Process / SOP:**
```yaml
---
title: Weekly Knowledge Review
created: 2026-02-19
updated: 2026-02-19
type: process
status: active
tags: [maintenance, knowledge-management]
frequency: weekly
last_run: 2026-02-17
---
```

**Financial:**
```yaml
---
title: Anthropic Invoice Feb 2026
created: 2026-02-19
updated: 2026-02-19
type: financial
status: active
tags: [invoices, anthropic, ai]
amount: 103.34
currency: USD
vendor: Anthropic
---
```

**Draft / Writing:**
```yaml
---
title: Git Memory Protocol Blog Post
created: 2026-02-19
updated: 2026-02-19
type: draft
status: draft
tags: [blog, knowledge-management]
branch: draft/git-memory-blog
target_date: 2026-03-01
audience: developers, PKM community
---
```

### Adapting Frontmatter to Your Project

The core fields (`title`, `created`, `updated`, `type`, `status`, `tags`) are universal — keep them for every vault.

The types and extended fields should match your project:

**Software project vault** — Add types like `bug`, `feature`, `spike`, `adr` (architecture decision record). Add fields like `priority`, `assignee`, `pr_url`.

**Content/media vault** — Add types like `script`, `outline`, `asset`. Add fields like `platform`, `publish_date`, `word_count`, `format`.

**Client/consulting vault** — Add types like `client`, `engagement`, `deliverable`, `invoice`. Add fields like `client_name`, `due_date`, `billable_hours`.

**Personal knowledge vault** — The defaults above are probably enough. Add `source` liberally for reference notes.

**Team operations vault** — Add types like `policy`, `runbook`, `incident`, `retrospective`. Add fields like `team`, `severity`, `action_items`.

**The rule:** Start with the defaults. Add custom types/fields only when you find yourself repeatedly wanting metadata that doesn't fit. Every field you add is a field someone has to fill out — keep it lean.

### Dataview Query Examples

Once notes have frontmatter, you can query them in Obsidian:

```dataview
TABLE status, updated
FROM ""
WHERE type = "reference" AND status != "archived"
SORT updated DESC
```

```dataview
LIST
FROM ""
WHERE status = "seed"
SORT created ASC
```

```dataview
TABLE phase, owner
FROM ""
WHERE type = "project" AND status = "active"
```

---

## 3. Folder Structure

Define your vault's top-level folders. Each folder gets a **commit strategy**: direct (living docs) or branch (exploratory work).

| Folder | Purpose | Strategy |
|---|---|---|
| `00-index/` | Navigation, MOCs, dashboards | Direct |
| `10-[area]/` | _[describe]_ | _[direct/branch]_ |
| `20-[area]/` | _[describe]_ | _[direct/branch]_ |
| `30-[area]/` | _[describe]_ | _[direct/branch]_ |
| `40-[area]/` | _[describe]_ | _[direct/branch]_ |
| `70-archive/` | Completed/retired content | Direct |

### Strategy Decision Rule

**Direct commit** when the content is:
- Factual, atomic, immediately useful
- A living document that changes continuously
- A record of something that happened (log, decision, receipt)

**Branch** when the content is:
- Exploratory, uncertain, or multi-step
- Research that needs drafting before it's trustworthy
- A deliverable that goes through iteration

---

## 4. Branch Naming

Format: `<type>/<kebab-case-descriptor>`

### Standard Types

| Type | Use For | Example |
|---|---|---|
| `research/` | Investigation, deep dives | `research/competitor-analysis` |
| `project/` | Scoped project work | `project/website-redesign` |
| `explore/` | Speculative, open-ended | `explore/new-revenue-streams` |
| `workflow/` | Process design, automation | `workflow/onboarding-v2` |
| `review/` | Audit, review cycles | `review/q1-retrospective` |
| `draft/` | Content drafts, writing | `draft/launch-announcement` |

### Custom Types (add your own)

| Type | Use For | Example |
|---|---|---|
| _[type]/_ | _[describe]_ | _[example]_ |

### Rules
- Lowercase, hyphens only (no underscores, no spaces)
- 2–4 word descriptors
- Add date suffix if time-scoped: `research/market-scan-2026-03`

---

## 5. Commit Messages

Format: `<type>(<scope>): <what changed>`

### Types

| Type | When |
|---|---|
| `add` | New file or major new section |
| `update` | Meaningful change to existing content |
| `distill` | Condensed, refined, removed noise |
| `archive` | Moved to archive folder |
| `link` | Added cross-links, updated MOCs |
| `fix` | Corrected errors, broken links |
| `merge-prep` | Pre-merge cleanup (required before merge) |

### Scope
Use folder names or short aliases. Define yours:

| Alias | Maps To |
|---|---|
| `index` | `00-index/` |
| _[alias]_ | _[folder]_ |
| `vault` | Vault-wide changes |

### Examples
```
add(research): competitor pricing analysis Q1 2026
update(ops): updated vendor contact list
distill(reference): compressed raw interview notes into findings
link(index): added competitor analysis to Research MOC
merge-prep(research/competitor-analysis): removed draft scaffolding
```

### What's Commitworthy
- A note is useful if recalled tomorrow
- A finding, decision, or connection has been captured
- You're switching context (save your state)
- Content has been reorganized or cleaned up

### What's NOT Commitworthy
- Half-sentences, placeholder dumps
- Unprocessed raw source material
- Temporary scratch files

---

## 6. The Merge Protocol

**Core principle:** The merge IS the cleanup. Don't plan to clean up after. Clean up before.

### Pre-Merge Checklist

**Content**
- [ ] Findings distilled into clean, retrievable notes
- [ ] Scaffolding removed or archived
- [ ] No `TODO` / `TBD` / `FIXME` / `HACK` in files going to main
- [ ] Factual claims verified (or flagged `[UNVERIFIED]`)

**Structure**
- [ ] Relevant MOC(s) in index folder updated
- [ ] Cross-links to related notes added
- [ ] Files in correct folders per scope rules
- [ ] File names follow vault conventions

**Housekeeping**
- [ ] `merge-prep` commit exists on the branch
- [ ] No unrelated changes on the branch
- [ ] Branch description matches what was actually done

### Merge Decision

**Self-merge** (agent or contributor can merge without review) when:
- Content is factual/reference, not strategic
- No decisions or recommendations are embedded
- Checklist is fully green
- Scope didn't expand beyond original intent

**Flag for review** when:
- Contains recommendations or proposed decisions
- Something unexpected was found
- Scope exceeded original intent
- Uncertain about correctness

### After Merge
1. Delete the branch: `git branch -d <branch>`
2. Push deletion: `git push origin --delete <branch>`
3. Log the merge (daily log, project tracker, etc.)

---

## 7. Stale Branch Policy

| Age | Action |
|---|---|
| < 7 days | Normal — in progress |
| 7–14 days | Review: still active? Checkpoint commit or decide fate. |
| 14–30 days | Escalate: notify owner. Don't let it drift silently. |
| > 30 days | Default: extract anything valuable, delete the branch. |

**Branches are thinking space, not storage.** If work is paused indefinitely, extract findings into a note on main and kill the branch.

---

## 8. Maintenance Cadence

### Weekly (pick one session)
- [ ] Review all open branches — merge or prune
- [ ] Verify MOCs reflect current vault state
- [ ] Check for orphaned notes (no inbound links)

### Monthly
- [ ] Full main consolidation sweep
- [ ] Review archive for permanent deletion candidates
- [ ] Tag main if it's a meaningful knowledge state: `v2026-02-monthly`

### After Major Project Completion
- [ ] Merge all project branches
- [ ] Update relevant MOCs
- [ ] Move completed project materials to archive
- [ ] Write a brief retrospective note

---

## 9. Git Hooks (Optional — Recommended)

Place in `.githooks/` and run `git config core.hooksPath .githooks`.

### commit-msg
Rejects commits that don't match `type(scope): description` format.

### pre-merge-commit
Blocks merges to main if:
- Files contain TODO/TBD/FIXME/HACK
- No `merge-prep` commit on the source branch

### post-merge
Reminds to delete the branch and logs the merge.

### Setup
```bash
chmod +x .githooks/*
git config core.hooksPath .githooks
```

Emergency bypass: `git merge --no-verify` (conscious decision, not accident).

---

## 10. Quick Reference

### Branch or Direct?
```
Living/operational document?  → Direct commit
Exploratory/multi-step work?  → Branch
Unsure?                       → Branch (safer default)
```

### Commit Cheatsheet
```
add(scope): new content
update(scope): changed content
distill(scope): refined content
archive(scope): moved to archive
link(scope): connected content
fix(scope): corrected content
merge-prep(branch): pre-merge cleanup
```

### Pre-Merge Go/No-Go
```
✅ Findings distilled
✅ Scaffolding removed
✅ MOC(s) updated
✅ Cross-links added
✅ No placeholder text
✅ merge-prep commit exists
→ MERGE
```

---

## 11. Adapting This Template

1. **Copy** this file into your new vault's index folder
2. **Fill in** Section 1 (identity) and Section 2 (folder structure)
3. **Add** custom branch types in Section 3 if needed
4. **Define** scope aliases in Section 4
5. **Copy** `.githooks/` from a reference vault or write your own
6. **Delete** this section

The protocol is intentionally opinionated. Override what doesn't fit, but have a reason. The defaults exist because undisciplined knowledge repos become graveyards.

---

*Maintained by: [owner]. Commit updates with: `update(index): GIT-VAULT-TEMPLATE — [what changed]`*
