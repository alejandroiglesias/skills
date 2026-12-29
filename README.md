# Agent Skills Collection

Reusable skills for compatible coding agents. Each skill lives in its own directory below `skills/` and is discovered through its `SKILL.md` file.

## Skills

| Skill | What it is for |
| --- | --- |
| [`basic-memory-vault-access`](skills/basic-memory-vault-access/SKILL.md) | Routes all access to the user's Obsidian Second Brain through Basic Memory MCP, including verification and explicit fallback handling. |
| [`code-review`](skills/code-review/SKILL.md) | Reviews a PR, a branch or local work with independent reviewers on several models, proves each finding, and ranks them with paste-ready comments or a fix list. |
| [`composition-first-architecture`](skills/composition-first-architecture/SKILL.md) | Guides architecture toward reusing, composing, and adapting mature components before building custom infrastructure. |
| [`eli5`](skills/eli5/SKILL.md) | Creates a simple, visual HTML explanation for someone with no prior knowledge of the topic. |
| [`git-workflow`](skills/git-workflow/SKILL.md) | Takes a change from branch to commit to pull request, following the repo's base, naming and template, without agent signatures. |
| [`implement-plan-with-subagents`](skills/implement-plan-with-subagents/SKILL.md) | Executes an existing development plan through worker and reviewer subagents with passive waits and focused review rounds. |
| [`issue-workflow`](skills/issue-workflow/SKILL.md) | Writes GitHub issues and status updates that open in plain words, and publishes only the exact text the user approved. |
| [`mcea-audit`](skills/mcea-audit/SKILL.md) | Audits AI alignment using the Maqasid Constitutional Execution Architecture (MCEA). Translates its principles into technical checks, evidence-based findings, and recommendations you can verify. |
| [`morning`](skills/morning/SKILL.md) | Runs a context-aware morning interview and records priorities and direction in today's Obsidian Daily Note. |
| [`night`](skills/night/SKILL.md) | Runs an end-of-day interview that compares plans with outcomes and prepares a smoother start for tomorrow. |
| [`preventing-agent-regressions`](skills/preventing-agent-regressions/SKILL.md) | Turns verified, repeatable agent mistakes into corrected behavior and narrowly scoped project instructions. |
| [`ub-mode`](skills/ub-mode/SKILL.md) | Applies Uncle Bob Martin's methodology: reduced principles for making code work, making it right, and following practice, including TDD, CRAP scores, duplication checks, and mutation testing. |
| [`weekly`](skills/weekly/SKILL.md) | Guides a weekly review, identifies patterns, defines the week's focus, and turns decisions into concrete tasks. |
| [`workflow-retrospective`](skills/workflow-retrospective/SKILL.md) | Extracts durable collaboration and workflow lessons after substantial work and proposes approved updates to project instructions. |

## Repository layout

```text
AGENTS.md
README.md
skills/
  <skill-name>/
    SKILL.md
scripts/
  install.sh
  list-skills.sh
  test-carry-changes.sh
  test-review-snapshot.sh
  test-shared-files.sh
  test-skill-size.sh
```

The repository is not limited to the skills that currently exist. Add a new `skills/<skill-name>/SKILL.md` directory and the CLI will discover it automatically.

## Helper scripts

| Script | Purpose |
| --- | --- |
| [`scripts/install.sh`](scripts/install.sh) | Installs skills from this checkout globally with the `skills` CLI and forwards any additional CLI arguments. |
| [`scripts/list-skills.sh`](scripts/list-skills.sh) | Prints a sorted list of every `SKILL.md` discovered under `skills/`, from any working directory. |
| [`scripts/test-carry-changes.sh`](scripts/test-carry-changes.sh) | Tests the `git-workflow` script that moves uncommitted edits to a new branch, including that untracked secrets and other stashes stay untouched. |
| [`scripts/test-review-snapshot.sh`](scripts/test-review-snapshot.sh) | Tests the `code-review` snapshot script in throwaway repositories, including that the user's tree, index, stash and refs stay untouched. |
| [`scripts/test-shared-files.sh`](scripts/test-shared-files.sh) | Fails when the copies of `writing-style.md` in `code-review`, `git-workflow` and `issue-workflow` differ. |
| [`scripts/test-skill-size.sh`](scripts/test-skill-size.sh) | Fails when any discovered `SKILL.md` reaches 20,000 bytes. |

## Install

Node.js with `npx` is required.

Run the wrapper without flags to let the `skills` CLI interactively choose which skills and agents to install globally:

```bash
./scripts/install.sh
```

The wrapper delegates to:

```bash
npx --yes skills add "$REPO" --global
```

`--global` is always applied by the wrapper. Every other argument is forwarded to `npx skills`, so you can use the CLI's non-interactive options when needed:

```bash
# Install every discovered skill to every supported agent
./scripts/install.sh --all

# Install one skill for one agent
./scripts/install.sh --skill morning --agent codex

# Copy files instead of using symlinks
./scripts/install.sh --copy
```

The CLI manages agent-specific destinations. During interactive installation, choose symlinks to share one canonical installed copy across agents or copies for independent agent-specific files. Rerun the install command after adding or editing a local skill to refresh the installed version.

## List skills

List every discovered skill from any working directory:

```bash
./scripts/list-skills.sh
```

The output contains sorted repository-relative paths in the form `skills/<skill-name>/SKILL.md`.

## Validate skill size

After adding or changing any skill, agents must run the size check before completing the work:

```bash
./scripts/test-skill-size.sh
```

The check fails when any `SKILL.md` under `skills/` reaches 20,000 bytes, including nested skills and excluding `node_modules`. Move supporting detail into the skill's `references/` directory when needed. Adapted from [Superpowers' skill-size test](https://github.com/obra/superpowers/blob/main/tests/skill-size/test-skill-size.sh).

The script resolves the repository from its own location, so it can also be invoked by absolute path from any working directory. Passing this check does not replace behavioral testing for skills that change agent behavior; see [AGENTS.md](AGENTS.md).

## Create a skill

Create a directory containing a `SKILL.md` file:

```bash
mkdir -p skills/my-skill
touch skills/my-skill/SKILL.md
```

The file should contain valid Agent Skills frontmatter with at least `name` and `description`, followed by the instructions for the agent.

Add every new, renamed, or removed skill to the [Skills](#skills) table in the same change, then verify discovery with:

```bash
./scripts/list-skills.sh
```
