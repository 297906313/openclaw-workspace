param(
    [string]$WorkspaceRoot = ""
)

$ErrorActionPreference = "Stop"

if (-not $WorkspaceRoot) {
    $WorkspaceRoot = Split-Path -Parent $PSScriptRoot
}

$gitleaksExe = Join-Path $PSScriptRoot "bin\\windows\\gitleaks.exe"
$venvPython = Join-Path $PSScriptRoot ".venvs\\markitdown\\Scripts\\python.exe"
$sampleDir = Join-Path $WorkspaceRoot "tools\\tmp"
$sampleHtml = Join-Path $sampleDir "markitdown-sample.html"
$sampleMd = Join-Path $sampleDir "markitdown-sample.md"

if (-not (Test-Path $gitleaksExe)) {
    throw "Missing gitleaks binary at $gitleaksExe"
}

if (-not (Test-Path $venvPython)) {
    throw "Missing MarkItDown environment at $venvPython"
}

New-Item -ItemType Directory -Path $sampleDir -Force | Out-Null

@"
<html>
  <body>
    <h1>OpenClaw Safe Tooling Test</h1>
    <p>MarkItDown should convert this HTML into Markdown.</p>
  </body>
</html>
"@ | Set-Content -Path $sampleHtml -Encoding UTF8

Write-Host "Checking gitleaks version..."
& $gitleaksExe version

Write-Host "Checking MarkItDown module..."
& $venvPython -m markitdown --help | Out-Null
& $venvPython -m markitdown $sampleHtml | Set-Content -Path $sampleMd -Encoding UTF8

if (-not (Test-Path $sampleMd)) {
    throw "MarkItDown did not produce expected output file."
}

$reportPath = Join-Path $sampleDir "gitleaks-report.json"

Write-Host "Running bounded gitleaks scan against workspace..."
& $gitleaksExe dir $WorkspaceRoot --no-banner --report-format json --report-path $reportPath

if (-not (Test-Path $reportPath)) {
    throw "Gitleaks did not produce a report."
}

Write-Host "Safe tooling validation passed."
Write-Host "Artifacts:"
Write-Host "  $sampleMd"
Write-Host "  $reportPath"
