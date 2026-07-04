# THETA Agent Workflow Skill

**English** | [中文](README_zh.md)

Portable agent workflow skill for running safe THETA topic-modeling workflows.

This repository publishes the standalone copy of the THETA workflow skill. The same skill is also mirrored inside the main [CodeSoul-co/THETA](https://github.com/CodeSoul-co/THETA) repository at `skills/theta-workflow/`.

## What It Does

`theta-workflow` guides an agent through the full THETA workflow:

- Check whether a usable THETA repository exists before doing anything else.
- Confirm cloning if the repository is missing.
- Inspect environment, `.env`, model paths, and datasets read-only.
- Choose embedding behavior safely: cloud only for `zero_shot`; local models for supervised, unsupervised, or finetune-capable workflows.
- Recommend models and parameters.
- Generate commands without executing them.
- Require explicit confirmation before writing files, installing dependencies, calling cloud APIs, downloading models, training, overwriting, deleting, or changing git state.
- Read and explain model outputs, tuning needs, and report options.

The skill is plain Markdown plus a read-only Python helper. It does not require a Codex-specific API and can be used by any agent runtime that can read local files and follow skill-style instructions.

## Repository Layout

```text
theta-workflow/
├── SKILL.md
├── agents/
│   └── openai.yaml
├── references/
│   ├── commands.md
│   ├── confirmation-flow.en.md
│   ├── confirmation-flow.zh.md
│   ├── result-analysis.md
│   ├── user-questions.md
│   └── workflow.md
└── scripts/
    └── inspect_theta_env.py
```

## Generic Installation

Copy the skill folder into your agent runtime's skill directory:

```bash
mkdir -p "<AGENT_SKILLS_DIR>"
cp -R theta-workflow "<AGENT_SKILLS_DIR>/theta-workflow"
```

If your runtime does not have a skill directory, point the agent directly at:

```text
theta-workflow/SKILL.md
```

Example prompt:

```text
Use the THETA Workflow skill in theta-workflow to help me run THETA topic modeling on a policy-text dataset.
```

If your runtime supports named skill invocation, `$theta-workflow` can be used as the skill name.

## Optional Codex-Compatible Installation

```bash
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
cp -R theta-workflow "${CODEX_HOME:-$HOME/.codex}/skills/theta-workflow"
```

Restart or reload the runtime if it caches available skills.

## Read-Only Preflight

From a THETA checkout, run:

```bash
python theta-workflow/scripts/inspect_theta_env.py \
  --repo /path/to/THETA \
  --dataset data/example \
  --mode zero_shot
```

The helper never writes files, installs dependencies, calls APIs, starts training, or prints secret values.

## Sync With THETA

This standalone repository mirrors the skill stored in the main [CodeSoul-co/THETA](https://github.com/CodeSoul-co/THETA) repository. The THETA README also links back to this standalone skill repository.

Pull the latest skill from a THETA checkout:

```bash
bash scripts/sync_from_theta.sh /path/to/THETA
```

Push local standalone edits back into a THETA checkout:

```bash
bash scripts/sync_to_theta.sh /path/to/THETA
```

After syncing in either direction, run:

```bash
python /path/to/skill-creator/scripts/quick_validate.py theta-workflow
python theta-workflow/scripts/inspect_theta_env.py --repo /path/to/THETA --json
```
