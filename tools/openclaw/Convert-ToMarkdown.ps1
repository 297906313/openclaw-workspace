param(
    [Parameter(Mandatory)]
    [ValidateSet("coder", "qa", "documenter", "scout")]
    [string]$Agent,

    [Parameter(Mandatory)]
    [string]$InputPath,

    [Parameter(Mandatory)]
    [string]$OutputPath
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$venvPython = Join-Path $repoRoot "tools\\.venvs\\markitdown\\Scripts\\python.exe"

function Resolve-RepoPath {
    param(
        [Parameter(Mandatory)]
        [string]$Base,
        [Parameter(Mandatory)]
        [string]$Candidate
    )

    $resolved = [System.IO.Path]::GetFullPath((Join-Path $Base $Candidate))
    $rootWithSep = $Base.TrimEnd('\') + '\'
    if ($resolved -ne $Base -and -not $resolved.StartsWith($rootWithSep, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Path escapes repository root: $Candidate"
    }
    return $resolved
}

if (-not (Test-Path $venvPython)) {
    throw "Missing MarkItDown environment. Run .\\tools\\Install-SafeTooling.ps1 first."
}

$inputFull = Resolve-RepoPath -Base $repoRoot -Candidate $InputPath
$outputFull = Resolve-RepoPath -Base $repoRoot -Candidate $OutputPath

if (-not (Test-Path $inputFull)) {
    throw "Input file not found: $inputFull"
}

if ($Agent -eq "documenter") {
    $relativeOutput = $outputFull.Substring($repoRoot.Length).TrimStart('\').Replace('\', '/')
    $allowed = $relativeOutput -eq "README.md" -or $relativeOutput.StartsWith("docs/") -or $relativeOutput.StartsWith("state/")
    if (-not $allowed) {
        throw "documenter may write only documentation outputs. Refusing: $relativeOutput"
    }
}

New-Item -ItemType Directory -Path (Split-Path -Parent $outputFull) -Force | Out-Null

& $venvPython -m markitdown $inputFull | Set-Content -Path $outputFull -Encoding UTF8

[pscustomobject]@{
    agent = $Agent
    input = $inputFull
    output = $outputFull
} | ConvertTo-Json -Depth 3
