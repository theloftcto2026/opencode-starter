<#
.SYNOPSIS
    Scans the opencode-starter repo for company-specific or sensitive terms.

.DESCRIPTION
    Every text file under the repo root is checked against a list of forbidden
    patterns: company names, owner names, local absolute paths, internal
    project names, hosting vendors, and confidentiality lines. If anything
    matches, the script prints each hit with its file and line number and
    exits with code 1. A clean run prints nothing and exits 0.

    This is a gate, not a guarantee: keep the pattern list current as the
    internal source changes.

.PARAMETER Root
    Repo root to scan. Defaults to the parent of this script's folder.

.EXAMPLE
    pwsh -File scripts/check-forbidden-terms.ps1
#>
[CmdletBinding()]
param(
    [string]$Root
)

$ErrorActionPreference = 'Stop'

if (-not $Root) {
    $Root = Split-Path -Parent $PSScriptRoot
}

if (-not (Test-Path -LiteralPath $Root)) {
    Write-Error "Root not found: $Root"
    exit 2
}

# Forbidden patterns. Keys are the human-readable label shown on a hit.
$patterns = [ordered]@{
    'Company name (Nentech)'      = 'Nentech'
    'Brand name (The Loft)'       = 'The\s+Loft'
    'Brand name (Loft IT)'        = 'Loft\s+IT'
    'Owner name (Omar)'           = '\bOmar\b'
    'User home path (biteuwo)'    = 'biteuwo'
    'Absolute D: path'            = 'D:\\'
    'Absolute C:\Users path'      = 'C:\\Users\\'
    'Registered entity (DTI)'     = '\bDTI\b'
    'Tax entity (BIR)'            = '\bBIR\b'
    'Privacy regulator (NPC)'     = '\bNPC\b'
    'Hosting vendor (Hostinger)'  = 'Hostinger'
    'Hosting vendor (DO)'         = 'DigitalOcean'
    'Internal product (UniCentum)' = 'UniCentum'
    'Internal repo (loft-internal)' = 'loft-internal'
    'Access register'             = 'Access-Register'
    'Property line'               = 'Property\s+of'
    'Confidentiality line'        = 'Confidential'
}

# Directories never scanned.
$excludeDirs = @('.git', 'node_modules', '.venv', 'dist', 'build', '.github')

# Skip this script itself: it legitimately contains every pattern.
$selfPath = $PSCommandPath

$files = Get-ChildItem -LiteralPath $Root -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object {
        $full = $_.FullName
        if ($selfPath -and ($full -eq $selfPath)) { return $false }
        $parts = $full.Split([IO.Path]::DirectorySeparatorChar)
        foreach ($dir in $excludeDirs) {
            if ($parts -contains $dir) { return $false }
        }
        return $true
    }

$hits = New-Object System.Collections.Generic.List[object]

foreach ($label in $patterns.Keys) {
    $pattern = $patterns[$label]
    foreach ($file in $files) {
        try {
            $matches = Select-String -LiteralPath $file.FullName -Pattern $pattern -AllMatches -ErrorAction SilentlyContinue
        } catch {
            continue
        }
        foreach ($m in $matches) {
            $rel = $file.FullName.Substring($Root.Length).TrimStart('\', '/')
            $hits.Add([pscustomobject]@{
                Label = $label
                File  = $rel
                Line  = $m.LineNumber
                Text  = $m.Line.Trim()
            })
        }
    }
}

if ($hits.Count -eq 0) {
    Write-Host "Clean: no forbidden terms found under $Root" -ForegroundColor Green
    exit 0
}

Write-Host "Forbidden terms found ($($hits.Count)):" -ForegroundColor Red
$hits | Sort-Object File, Line | Format-Table -AutoSize -Wrap |
    Out-String -Width 200 |
    Write-Host
exit 1
