RIPEMD-128/160 CLI for Windows (GCC)

This folder contains the reference C implementations of RIPEMD-128 and RIPEMD-160 from the classic Schneier-era sources (Antoon Bosselaers, ESAT-COSIC), wrapped as simple Windows CLI tools and build scripts using GCC (MinGW-w64).

What you get
- rmd160.exe: computes RIPEMD-160 digests
- rmd128.exe: computes RIPEMD-128 digests
- build.ps1: PowerShell build script (uses gcc)
- Makefile: optional, for environments with make
- test.ps1: runs built-in test suites and a few spot checks

Requirements
- Windows 10+
- GCC available in PATH (MinGW-w64 recommended)
- PowerShell 5+ (or PowerShell 7)

Build
Using PowerShell:
  pwsh -NoLogo -File .\build.ps1

Using make (if available):
  make

Usage
Hash a string (no space between -s and the string):
  .\rmd160.exe -sabc
  .\rmd128.exe -sabc

Hash a file (binary mode):
  .\rmd160.exe path\to\file.bin
  .\rmd128.exe path\to\file.bin

Run built-in test suite and time trial:
  .\rmd160.exe -x
  .\rmd160.exe -t
  .\rmd128.exe -x
  .\rmd128.exe -t

Notes
- hashtest.c is the original test driver. We produce two binaries by compiling it against rmd160.c (default 160-bit) and against rmd128.c with -DRMDsize=128.
- The test suite prints each message and the resulting hash in hex; it’s intended for visual verification against known-answer tests.

Security
These implementations are for educational and compatibility purposes. For modern applications, consider using well-maintained libraries and modern hash functions as appropriate for your use case.

License
The original source files carry the copyright notice of Katholieke Universiteit Leuven (1996). This repository only adds build/test scaffolding.


