# AGENTS.md

This repository is the default OpenClaw project workspace.

## Startup Rule

When a task targets this repo:

1. Read `README.md`
2. Read relevant files in `docs/`
3. Confirm whether work belongs in `projects/`, `tools/`, or `docs/`
4. Make the smallest correct change first

## Guardrails

- Never commit secrets.
- Prefer project-local scripts over global machine changes.
- Put planning and design notes in `docs/`.
- Put reusable utilities in `tools/`.
- Put product or prototype code in `projects/`.

## Default Assumption

If the user says "use my workspace repo" without naming a subproject, start from this repository root.
