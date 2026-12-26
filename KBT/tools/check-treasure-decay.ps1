$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$classes = Join-Path $env:TEMP ('kbt-decay-check-' + [guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $classes
javac -d $classes (Join-Path $PSScriptRoot 'ArchiveBridgeBackups.java') (Join-Path $PSScriptRoot 'CheckTreasureDecay.java')
if ($LASTEXITCODE -ne 0) { throw 'Could not compile the Treasure decay checks' }
java --class-path $classes CheckTreasureDecay $projectRoot
if ($LASTEXITCODE -ne 0) { throw 'Treasure decay validation failed' }
