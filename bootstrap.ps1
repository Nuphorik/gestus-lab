$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & node bootstrap.js
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
} finally {
    Pop-Location
}
