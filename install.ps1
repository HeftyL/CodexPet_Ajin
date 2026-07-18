$ErrorActionPreference = 'Stop'

$ajinRepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ajinPetDir = Join-Path $env:USERPROFILE '.codex\pets\ajin'

New-Item -ItemType Directory -Force -Path $ajinPetDir | Out-Null
Copy-Item -LiteralPath (Join-Path $ajinRepoDir 'pet.json') -Destination (Join-Path $ajinPetDir 'pet.json') -Force
Copy-Item -LiteralPath (Join-Path $ajinRepoDir 'spritesheet.webp') -Destination (Join-Path $ajinPetDir 'spritesheet.webp') -Force

Write-Host "Ajin installed to $ajinPetDir"
Write-Host 'Restart Codex if the pet list does not refresh immediately.'
