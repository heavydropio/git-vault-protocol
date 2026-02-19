# Git-Managed Obsidian Vault — Adaptable Template

**Version:** 1.0 | **Purpose:** Reusable git workflow for any Obsidian vault project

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

## 2. Folder Structure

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

## 3. Branch Naming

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

## 4. Commit Messages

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

## 5. The Merge Protocol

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

## 6. Stale Branch Policy

| Age | Action |
|---|---|
| < 7 days | Normal — in progress |
| 7–14 days | Review: still active? Checkpoint commit or decide fate. |
| 14–30 days | Escalate: notify owner. Don't let it drift silently. |
| > 30 days | Default: extract anything valuable, delete the branch. |

**Branches are thinking space, not storage.** If work is paused indefinitely, extract findings into a note on main and kill the branch.

---

## 7. Maintenance Cadence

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

## 8. Git Hooks (Optional — Recommended)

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

## 9. Quick Reference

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

## 10. Adapting This Template

1. **Copy** this file into your new vault's index folder
2. **Fill in** Section 1 (identity) and Section 2 (folder structure)
3. **Add** custom branch types in Section 3 if needed
4. **Define** scope aliases in Section 4
5. **Copy** `.githooks/` from a reference vault or write your own
6. **Delete** this section

The protocol is intentionally opinionated. Override what doesn't fit, but have a reason. The defaults exist because undisciplined knowledge repos become graveyards.

---

*Maintained by: [owner]. Commit updates with: `update(index): GIT-VAULT-TEMPLATE — [what changed]`*
