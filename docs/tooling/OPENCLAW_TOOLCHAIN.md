# OpenClaw Toolchain

This repository exposes approved repo-local tools for OpenClaw agents.

## Repo Skills

- `skills/secret-scan/SKILL.md`
- `skills/doc-to-markdown/SKILL.md`

## Repo Wrappers

- `tools/openclaw/Invoke-GitleaksScan.ps1`
- `tools/openclaw/Convert-ToMarkdown.ps1`

## Role Permissions

### coder

- may use `doc-to-markdown`
- may not use `secret-scan`

### qa

- may use `doc-to-markdown`
- may use `secret-scan`

### documenter

- may use `doc-to-markdown`
- output must stay in documentation targets
- may not use `secret-scan`

### scout

- may use `doc-to-markdown`
- may use `secret-scan`
- may not install third-party tools or execute downloaded code

## Why This Layout

- skills live in the repository, not machine-local dotfolders
- actual binaries remain project-local under `tools/`
- wrappers enforce repo-bound paths and role allowlists
- OpenClaw can call the wrappers with existing command tools
