<#
.SYNOPSIS
    Windows PowerShell wrapper for scripts/verify.sh (unlinear-me/mad).
.PARAMETER Mode
    Verification mode: 'ci' (fast structural/budget/hygiene gate) or 'release' (full v1.0.0 gate).
.EXAMPLE
    .\scripts\verify.ps1 -Mode ci
    .\scripts\verify.ps1 -Mode release
#>
param(
    [ValidateSet("ci", "release")]
    [string]$Mode = "ci"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Push-Location $RepoRoot

try {
    $VerifySh = Join-Path $PSScriptRoot "verify.sh"
    $Bash = Get-Command bash -ErrorAction SilentlyContinue

    if ($Bash) {
        # Prefer Git Bash on Windows (avoid WSL bash if Git Bash is installed)
        $GitBash = "C:\Program Files\Git\bin\bash.exe"
        $Runner = if (Test-Path $GitBash) { $GitBash } else { $Bash.Source }
        & $Runner $VerifySh "--$Mode"
        exit $LASTEXITCODE
    }

    Write-Error "bash (Git Bash) was not found in PATH. Install Git for Windows or run scripts/verify.sh from Git Bash."
    exit 1
}
finally {
    Pop-Location
}
