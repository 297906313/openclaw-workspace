param(
    [Parameter(Mandatory)]
    [ValidateSet("qa", "scout")]
    [string]$Agent,

    [string]$TargetPath = ".",

    [string]$ReportPath = ""
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$gitleaksExe = Join-Path $repoRoot "tools\\bin\\windows\\gitleaks.exe"
$configPath = Join-Path $repoRoot ".gitleaks.toml"
$tmpDir = Join-Path $repoRoot "tools\\tmp"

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

if (-not (Test-Path $gitleaksExe)) {
    throw "Missing gitleaks binary. Run .\\tools\\Install-SafeTooling.ps1 first."
}

if (-not (Test-Path $configPath)) {
    throw "Missing gitleaks config at $configPath"
}

New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null

$scanPath = Resolve-RepoPath -Base $repoRoot -Candidate $TargetPath

if (-not $ReportPath) {
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $ReportPath = Join-Path $tmpDir "gitleaks-$Agent-$timestamp.json"
} else {
    $ReportPath = Resolve-RepoPath -Base $repoRoot -Candidate $ReportPath
}

& $gitleaksExe dir $scanPath --config $configPath --no-banner --no-color --redact 20 --report-format json --report-path $ReportPath
$exitCode = $LASTEXITCODE

$findings = 0
if (Test-Path $ReportPath) {
    $raw = Get-Content $ReportPath -Raw
    if ($raw.Trim()) {
        try {
            $json = $raw | ConvertFrom-Json
            if ($json -is [System.Array]) {
                $findings = $json.Count
            } elseif ($null -ne $json) {
                $findings = 1
            }
        } catch {
            $findings = -1
        }
    }
}

[pscustomobject]@{
    agent = $Agent
    target = $scanPath
    report = $ReportPath
    findings = $findings
    exitCode = $exitCode
} | ConvertTo-Json -Depth 3
