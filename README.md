# openclaw-workspace

This repository is the default long-term project workspace for the local OpenClaw + Hive Mind setup.

## Purpose

Use this repo as the main landing zone for:

- new project experiments
- workflow prototypes
- OpenClaw-integrated tooling
- notes, plans, and implementation tasks that should live in version control

## Working Rules

- Treat this repository as the default project root unless another repo is explicitly named.
- Keep planning documents in `docs/`.
- Keep executable project code under `projects/`.
- Keep shared utilities under `tools/`.
- Do not commit secrets, tokens, or local machine-only credentials.

## Initial Layout

```text
openclaw-workspace/
  docs/
  projects/
  tools/
  .gitignore
  AGENTS.md
  README.md
```

## Next Step

Create the first real project under `projects/` or add a project brief under `docs/`.

## Safe Tooling

This workspace includes a project-local path for trialing approved external tools without turning them into machine-wide dependencies.

- Policy and approved candidates: `docs/tooling/SAFE_TOOLING.md`
- OpenClaw role wiring: `docs/tooling/OPENCLAW_TOOLCHAIN.md`
- Install approved local tools: `powershell -ExecutionPolicy Bypass -File .\tools\Install-SafeTooling.ps1`
- Validate local tools: `powershell -ExecutionPolicy Bypass -File .\tools\Test-SafeTooling.ps1`
- Secret scan behavior is tuned by `.gitleaks.toml` so generated local tool artifacts do not drown out real findings

Current approved trials:

- `gitleaks` for secret detection
- `markitdown` for document-to-Markdown conversion
