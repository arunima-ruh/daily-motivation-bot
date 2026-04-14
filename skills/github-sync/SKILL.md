---
name: github-sync
version: 1.0.0
description: "Full GitHub sync lifecycle for deployed agents: bridge runtime files to git repo, detect changes, commit, push, create PRs, merge, and pull back updates. Installed automatically with every deployed agent."
user-invocable: true
metadata:
  openclaw:
    always: true
    requires:
      bins: [git, gh]
      env: [GITHUB_TOKEN]
      primaryEnv: GITHUB_TOKEN
---

# GitHub Sync Skill

Manage your own source code lifecycle from inside the VM. This skill covers the full sync flow: detecting runtime changes, committing to a branch, pushing, creating pull requests, merging, and pulling back the merged result.

## Prerequisites

- Git repo cloned at `~/agents/{AGENT_NAME}/` with `origin` remote pointing to GitHub
- `GITHUB_TOKEN` env var set (used by `gh` CLI for API operations)
- `gh` CLI authenticated: `gh auth status` should succeed

---

## Directory Layout

```
~/.openclaw/ # Runtime workspace (live agent files)
  workspace/
    SOUL.md
    skills/{skill-name}/SKILL.md
    ...

~/agents/{AGENT_NAME}/ # Git repository clone
  SOUL.md
  skills/{skill-name}/SKILL.md
  openclaw.json
  ...
```

The runtime workspace (`~/.openclaw/`) is where the agent actively reads and writes files. The git repo (`~/agents/{AGENT_NAME}/`) is the versioned copy. These two directories must be bridged before any git operation.

---

## Operations

### 1. Bridge Runtime Files to Git Repo

**Run this before every git operation.** Copies live runtime changes from `~/.openclaw/` into the git repo so `git diff` can see them.

```bash
AGENT_PATH=~/agents/${AGENT_NAME}
OPENCLAW_DIR=~/.openclaw

# Ensure target directories exist
mkdir -p ${AGENT_PATH}/skills ${AGENT_PATH}/workspace

# Copy workspace .md files
for f in ${OPENCLAW_DIR}/workspace/*.md; do
  [ -f "$f" ] && cp "$f" ${AGENT_PATH}/workspace/
done

# Copy skills from runtime to repo
cp -r ${OPENCLAW_DIR}/skills/* ${AGENT_PATH}/skills/ 2>/dev/null || true

# Remove skills that were deleted at runtime
for d in ${AGENT_PATH}/skills/*/; do
  name=$(basename "$d")
  [ ! -d "${OPENCLAW_DIR}/skills/$name" ] && rm -rf "$d"
done 2>/dev/null || true
```

### 2. Detect Changes

Check what has changed since the last commit.

```bash
cd ~/agents/${AGENT_NAME}

# Show modified, added, deleted files
git status --short

# Show detailed diff
git diff HEAD

# Show untracked files
git ls-files --others --exclude-standard
```

**Output interpretation:**
- `M` = modified
- `A` = added (staged)
- `D` = deleted
- `??` = untracked (new file)

### 3. Commit and Push to Branch

Stage all changes, commit with a descriptive message, and push to a feature branch.

```bash
cd ~/agents/${AGENT_NAME}

# Configure git identity
git config user.email "agent@openclaw.dev"
git config user.name "OpenClaw Agent"

# Create a new branch (pick the right prefix for the change type)
BRANCH="feature/{description}" # new capability or skill
# BRANCH="fix/{description}" # bug fix or correction
# BRANCH="update/{description}" # configuration, dependency, or skill update
git checkout -b ${BRANCH}

# Stage all changes
git add -A

# Commit with descriptive message
git commit -m "feat: <describe what changed>

Changed files:
$(git diff --cached --name-only | head -20)

Triggered by: agent runtime"

# Push to remote
git push origin ${BRANCH}
```

**Branch naming format:** `{type}/{description}` where `{description}` is a short kebab-case summary.

| Prefix | When to use | Example |
|--------|-------------|---------|
| `feature/` | New capability, skill, or integration added | `feature/add-webhook-handler` |
| `fix/` | Bug fix or correction | `fix/cron-schedule-timezone` |
| `update/` | Configuration, dependency, or skill update | `update/soul-personality-tweak` |

### 4. Create Pull Request

Create a PR from the pushed branch to `main`. PRs are **always** created against `main`.

```bash
cd ~/agents/${AGENT_NAME}

gh pr create \
  --base main \
  --head ${BRANCH} \
  --title "<short description of changes>" \
  --body "## Summary
<describe what changed and why>

## Changed Files
$(git diff main...${BRANCH} --name-only)

## Type
- [ ] New skill
- [ ] Skill update
- [ ] Configuration change
- [ ] Bug fix

---
*Created by OpenClaw agent at $(date -u +%Y-%m-%dT%H:%M:%SZ)*"
```

**Capture the PR URL from output** — `gh pr create` prints the URL on success.

> **Important:** The base branch is always `main`. Never create PRs targeting other branches.

### 5. Check PR Status

Monitor a PR's review and merge status.

```bash
cd ~/agents/${AGENT_NAME}

# Check PR status by number
gh pr view ${PR_NUMBER} --json state,mergeable,reviewDecision,statusCheckRollup

# List open PRs for this repo
gh pr list --state open

# Check specific fields
gh pr view ${PR_NUMBER} --json state -q .state
```

**States:** `OPEN`, `CLOSED`, `MERGED`

### 6. Merge Pull Request

Merge an approved PR using squash merge.

```bash
cd ~/agents/${AGENT_NAME}

# Squash merge (recommended — clean history)
gh pr merge ${PR_NUMBER} --squash --delete-branch

# Or merge commit
gh pr merge ${PR_NUMBER} --merge --delete-branch
```

### 7. Pull Merged Changes Back

After a PR is merged into `main`, pull the latest and sync back to the runtime workspace.

```bash
cd ~/agents/${AGENT_NAME}

# Switch to main and pull latest
git checkout main
git pull origin main

# Bridge: copy updated repo files back to runtime
OPENCLAW_DIR=~/.openclaw

# Copy skills from repo to runtime
cp -r ~/agents/${AGENT_NAME}/skills/* ${OPENCLAW_DIR}/skills/ 2>/dev/null || true

# Copy workspace files from repo to runtime
for f in ~/agents/${AGENT_NAME}/workspace/*.md; do
  [ -f "$f" ] && cp "$f" ${OPENCLAW_DIR}/workspace/
done

# Remove skills deleted in repo from runtime
for d in ${OPENCLAW_DIR}/skills/*/; do
  name=$(basename "$d")
  [ ! -d "~/agents/${AGENT_NAME}/skills/$name" ] && rm -rf "$d"
done 2>/dev/null || true
```

---

## Full Sync Flow (End-to-End)

When you need to save your work to GitHub:

1. **Bridge** runtime files to git repo (Operation 1)
2. **Detect** what changed (Operation 2)
3. **Commit and push** to a branch (Operation 3)
4. **Create PR** (Operation 4)
5. **Wait** for approval or auto-merge (Operation 5)
6. **Merge** the PR (Operation 6)
7. **Pull back** the merged result (Operation 7)

---

## Rules

- **Always bridge before git operations** — runtime files live in `~/.openclaw/`, git repo lives in `~/agents/{name}/`. Without bridging, `git diff` sees nothing.
- **Never commit `.env` files or secrets** — use `git add -A` only after confirming no sensitive files are staged. Check with `git status` first.
- **Branch names follow `{type}/{description}`** — use `feature/`, `fix/`, or `update/` prefix with a kebab-case description. No other prefixes.
- **PRs always target `main`** — never create PRs against other branches.
- **Never force-push** — always create new branches for changes.
- **Use descriptive commit messages** — explain what changed and why, not just "sync changes".
- **One PR per logical change** — don't bundle unrelated changes into a single PR.
- **Delete branches after merge** — keeps the repo clean. `--delete-branch` flag handles this.
- **Pull before pushing** — if working on an existing branch, `git pull origin ${BRANCH}` first to avoid conflicts.

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `gh: command not found` | Install: `curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \| sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg` |
| `gh auth` fails | Run `echo ${GITHUB_TOKEN} \| gh auth login --with-token` |
| `git push` rejected | Branch may be behind. Run `git pull origin ${BRANCH} --rebase` then push again |
| `fatal: not a git repository` | Ensure you're in `~/agents/{AGENT_NAME}/`, not `~/.openclaw/` |
| Merge conflicts | Pull latest main: `git checkout main && git pull`, then rebase: `git checkout ${BRANCH} && git rebase main` |
| No changes detected | Did you run the bridge step first? Runtime changes won't appear in git without bridging. |