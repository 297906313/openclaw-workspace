# Safe Tooling

This document records third-party tools that are approved for bounded local trials in `openclaw-workspace`.

## Approved For Trial

### Gitleaks

- Source: `https://github.com/gitleaks/gitleaks`
- Purpose: detect committed and uncommitted secrets before they spread through the workspace
- Safety level: `safe-to-trial`
- Trial boundary:
  - local CLI only
  - project-local binary under `tools/bin/windows/`
  - no background service
  - no auto-commit or auto-upload

### MarkItDown

- Source: `https://github.com/microsoft/markitdown`
- Purpose: convert documents into Markdown so OpenClaw can read and process them more reliably
- Safety level: `safe-to-trial`
- Trial boundary:
  - isolated virtual environment under `tools/.venvs/markitdown/`
  - local CLI only
  - explicit input and output paths
  - no shell escalation or system-wide install

## Hold For Review

### RepoMix

- Source: `https://github.com/yamadashy/repomix`
- Purpose: bundle repo context for model handoff
- Safety level: `review`
- Review reason:
  - repo packaging can unintentionally widen data exposure
  - should not be enabled until path allowlists and output handling are defined

## Operating Rule

These tools are opt-in helpers. They are not auto-run by OpenClaw, and they do not receive broader permissions by being present in the workspace.
