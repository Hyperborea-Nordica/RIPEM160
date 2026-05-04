param(
    [switch]$Clean
)

if ($Clean) {
    if (Test-Path rmd160.exe) { Remove-Item rmd160.exe -Force }
    if (Test-Path rmd128.exe) { Remove-Item rmd128.exe -Force }
}

$gcc = "gcc"
try {
    $null = & $gcc --version 2>$null
} catch {
    Write-Error "gcc not found in PATH. Install MinGW-w64 and ensure gcc is available."
    exit 1
}

Write-Host "Building rmd160.exe ..."
& $gcc -O2 -std=c89 -Wall -Wextra -pedantic hashtest.c rmd160.c -o rmd160.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Building rmd128.exe ..."
& $gcc -O2 -std=c89 -Wall -Wextra -pedantic -DRMDsize=128 hashtest.c rmd128.c -o rmd128.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Done."


