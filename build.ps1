$ErrorActionPreference = "Stop"

$projectRoot = $PSScriptRoot
$sjasm = Join-Path $projectRoot "..\..\..\Tools\sjasmplus\sjasmplus.exe"
$zesarux = Join-Path $projectRoot "..\..\..\Tools\zesarux\zesarux.exe"

Set-Location $projectRoot

if (-not (Test-Path -LiteralPath $sjasm -PathType Leaf)) {
    throw "No se encontró sjasmplus en la ruta relativa esperada: $sjasm"
}

if (-not (Test-Path -LiteralPath $zesarux -PathType Leaf)) {
    throw "No se encontró ZEsarUX en la ruta relativa esperada: $zesarux"
}

if (-not (Test-Path "build")) {
    New-Item -ItemType Directory -Path "build" | Out-Null
}

# Barra normal (/) para evitar el warning[backslash] de sjasmplus
& $sjasm "src/main.asm"

if ($LASTEXITCODE -eq 0) {
    # Si quieres una config propia para el proyecto (opcional):
    # $cfg = "build\zesarux-dev.cfg"
    & $zesarux --machine 48k --nowelcomemessage --quickexit "build\juego.sna"
}
