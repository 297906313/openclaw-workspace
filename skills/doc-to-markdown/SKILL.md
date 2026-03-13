# Document To Markdown Skill

Use this skill when an OpenClaw agent needs to convert a document into Markdown inside the repository.

## Entry Point

Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\openclaw\Convert-ToMarkdown.ps1 -Agent <coder|qa|documenter|scout> -InputPath <repo-relative-input> -OutputPath <repo-relative-output>
```

## Allowed Agents

- `coder`
- `qa`
- `documenter`
- `scout`

## Purpose

- normalize documents for reading, summarization, and documentation workflows
- keep conversions inside the repo so output can be reviewed and versioned

## Hard Rules

1. Input and output paths must stay inside this repository.
2. `documenter` may write only documentation-style outputs such as `docs/`, `README.md`, or delivery notes.
3. Do not overwrite source code files with conversion output.
4. If conversion fails because of unsupported media dependencies, report the dependency gap instead of improvising a parser.

## Outputs

- Markdown file at the requested repo-relative output path
- short note describing source, destination, and any conversion limitations
