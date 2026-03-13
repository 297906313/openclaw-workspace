# Secret Scan Skill

Use this skill when an OpenClaw agent needs a bounded repository secret scan.

## Entry Point

Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\openclaw\Invoke-GitleaksScan.ps1 -Agent <qa|scout> -TargetPath <repo-relative-path>
```

## Allowed Agents

- `qa`
- `scout`

## Purpose

- detect likely secrets inside the approved workspace repo
- generate a machine-readable report for review
- avoid scanning global machine paths or tool cache noise

## Hard Rules

1. Only scan paths inside this repository.
2. Do not modify source files during the scan.
3. Treat findings as leads to verify, not automatic truth.
4. `scout` may use this skill only for intake or risk review, never for blind approval.
5. `qa` may use this skill during acceptance and regression verification.

## Outputs

- JSON report under `tools/tmp/`
- short summary of scan scope, findings count, and next action
