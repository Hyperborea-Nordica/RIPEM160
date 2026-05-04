param(
    [switch]$Verbose
)

function Run-Test {
    param(
        [string]$Exe,
        [string]$Arg,
        [string]$Label
    )
    Write-Host "[$Exe] $Label" -ForegroundColor Cyan
    & .\$Exe $Arg
    if ($LASTEXITCODE -ne 0) { throw "Test failed: $Exe $Arg" }
}

if (!(Test-Path .\rmd160.exe) -or !(Test-Path .\rmd128.exe)) {
    Write-Host "Binaries not found. Building first..." -ForegroundColor Yellow
    & pwsh -NoLogo -File .\build.ps1
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

# Run built-in test suites
Run-Test -Exe "rmd160.exe" -Arg "-x" -Label "built-in test suite"
Run-Test -Exe "rmd128.exe" -Arg "-x" -Label "built-in test suite"

# Quick spot checks
Run-Test -Exe "rmd160.exe" -Arg "-sabc" -Label "hash string 'abc'"
Run-Test -Exe "rmd128.exe" -Arg "-sabc" -Label "hash string 'abc'"

# File hashing check
$tmpFile = New-TemporaryFile
Set-Content -NoNewline -Encoding ASCII -Path $tmpFile -Value "hello world"
Run-Test -Exe "rmd160.exe" -Arg $tmpFile -Label "hash file 'hello world'"
Run-Test -Exe "rmd128.exe" -Arg $tmpFile -Label "hash file 'hello world'"
Remove-Item $tmpFile -Force

Write-Host "All tests executed." -ForegroundColor Green


