<#
.SYNOPSIS
    Install/update Firefox uBlock Origin "My filters" from my_filter.txt.

.DESCRIPTION
    Writes a Firefox managed storage manifest for uBlock Origin containing
    toOverwrite.filters = <lines of my_filter.txt>, and registers it under
    HKCU\Software\Mozilla\ManagedStorage. No admin rights needed.

    Applies to every Firefox profile of the current Windows user that has uBO
    installed (the registry key is per Windows user, not per Firefox profile).

    uBO reads managed storage on every startup and replaces "My filters" when
    the content differs, so restart Firefox after deploying. While deployed,
    edits made in the uBO dashboard are reverted on the next launch; edit
    my_filter.txt and redeploy instead.

.PARAMETER Uninstall
    Remove the manifest and registry key. My filters keeps its last content.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File deploy\update-firefox-win.ps1
#>
param([switch]$Uninstall)

$ErrorActionPreference = 'Stop'

$ExtId    = 'uBlock0@raymondhill.net'
$RegKey   = "HKCU:\Software\Mozilla\ManagedStorage\$ExtId"
$Dir      = Join-Path $env:LOCALAPPDATA 'naparse-ublock-origin'
$Manifest = Join-Path $Dir "$ExtId.json"

if ($Uninstall) {
    Remove-Item -LiteralPath $RegKey, $Manifest -ErrorAction SilentlyContinue
    Write-Host 'Removed uBO managed storage manifest.'
    return
}

# ReadAllLines, not Get-Content: PS 5.1 serializes Get-Content's extra note
# properties, emitting objects instead of plain strings.
$filters = [IO.File]::ReadAllLines((Join-Path $PSScriptRoot '..\my_filter.txt'))

$json = [ordered]@{
    name        = $ExtId
    description = 'naparse-ublock-origin: my_filter.txt'
    type        = 'storage'
    data        = @{ toOverwrite = @{ filters = $filters } }
} | ConvertTo-Json -Depth 5

New-Item -ItemType Directory -Force -Path $Dir | Out-Null
# BOM-less UTF-8; Firefox's JSON reader rejects a BOM.
[IO.File]::WriteAllText($Manifest, $json, (New-Object Text.UTF8Encoding $false))

New-Item -Path $RegKey -Force | Out-Null
Set-Item -Path $RegKey -Value $Manifest

Write-Host "Deployed $($filters.Count) lines -> $Manifest"
if (Get-Process firefox -ErrorAction SilentlyContinue) {
    Write-Host 'Firefox is running: restart it to apply.'
}
