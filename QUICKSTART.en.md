Quickstart

1) Install GCC
- Install MinGW-w64 and add its bin folder to PATH (e.g., C:\mingw64\bin).

2) Build
- PowerShell:
  pwsh -NoLogo -File .\build.ps1

- Or with make:
  make

3) Use
- Hash a string:
  .\rmd160.exe -sabc
  .\rmd128.exe -sabc

- Hash a file:
  .\rmd160.exe path\to\file.bin
  .\rmd128.exe path\to\file.bin

- Built-in tests:
  .\rmd160.exe -x
  .\rmd128.exe -x

4) Run quick tests
  pwsh -NoLogo -File .\test.ps1

Troubleshooting
- "gcc not found": ensure MinGW-w64 is installed and gcc is in PATH.
- If execution policy blocks scripts: run PowerShell as Administrator and execute:
  Set-ExecutionPolicy -Scope CurrentUser RemoteSigned


