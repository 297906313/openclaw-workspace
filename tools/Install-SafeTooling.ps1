param(
    [string]$GitleaksVersion = "8.30.0",
    [string]$MarkItDownPackage = "markitdown[all]"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$binDir = Join-Path $PSScriptRoot "bin\\windows"
$venvDir = Join-Path $PSScriptRoot ".venvs\\markitdown"
$gitleaksExe = Join-Path $binDir "gitleaks.exe"
$gitleaksZip = Join-Path $binDir "gitleaks-$GitleaksVersion-windows-x64.zip"
$gitleaksUri = "https://github.com/gitleaks/gitleaks/releases/download/v$GitleaksVersion/gitleaks_${GitleaksVersion}_windows_x64.zip"
$drive = $gitleaksZip.Substring(0, 1).ToLowerInvariant()
$pathTail = $gitleaksZip.Substring(2) -replace "\\", "/"
$wslZipPath = "/mnt/$drive$pathTail"

function Install-GitleaksFromZip {
    param(
        [Parameter(Mandatory)]
        [string]$ZipPath
    )

    if (Test-Path $gitleaksExe) {
        Remove-Item $gitleaksExe -Force
    }

    Expand-Archive -Path $ZipPath -DestinationPath $binDir -Force
}

New-Item -ItemType Directory -Path $binDir -Force | Out-Null
New-Item -ItemType Directory -Path (Split-Path -Parent $venvDir) -Force | Out-Null

Write-Host "Installing project-local gitleaks $GitleaksVersion..."
try {
    Invoke-WebRequest -Uri $gitleaksUri -OutFile $gitleaksZip
}
catch {
    Write-Warning "Windows download failed, retrying through WSL..."
    wsl -d Ubuntu-24.04 -- bash -lc "mkdir -p \"$(dirname '$wslZipPath')\" && curl -L '$gitleaksUri' -o '$wslZipPath'"
}

if (-not (Test-Path $gitleaksZip)) {
    throw "Failed to download gitleaks archive from $gitleaksUri"
}

Install-GitleaksFromZip -ZipPath $gitleaksZip
Remove-Item $gitleaksZip -Force

Write-Host "Creating MarkItDown virtual environment..."
python -m venv $venvDir

$venvPython = Join-Path $venvDir "Scripts\\python.exe"

Write-Host "Upgrading pip in MarkItDown virtual environment..."
& $venvPython -m pip install --upgrade pip

Write-Host "Installing $MarkItDownPackage..."
& $venvPython -m pip install $MarkItDownPackage

Write-Host "Safe tooling install complete."
Write-Host "Gitleaks:" $gitleaksExe
Write-Host "MarkItDown venv:" $venvDir
