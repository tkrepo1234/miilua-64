# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `e7f23f112bce5c5069c9953225c44bc69af1f19b` | Build: the publishes take the libraries as the compile built them (BuildProjectReferences=false; a publish rebuilt Miilua.Common with DebugType=none while the test server publish copied it), one UI suite lock per machine (%TEMP%), the pool thread start for the kit, server, transport and Git tests (package SPEED) |
| Commit date | 2026-12-05T16:26:26+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 7,412,396 bytes, SHA-256 `1123e91b9d2b6a4847c0bfff06be531a22f8f016b7587dfb46b7999e74f98e53` |
| `miilua.7z.b64` | 10,013,239 bytes, 130043 lines |
<!-- package:end -->

## Unpack

PowerShell:

```powershell
[IO.File]::WriteAllBytes("$PWD\miilua.7z", [Convert]::FromBase64String((Get-Content -Raw miilua.7z.b64)))
Get-FileHash -Algorithm SHA256 miilua.7z
& "C:\Program Files\7-Zip\7z.exe" x miilua.7z
```

cmd: `certutil -decode miilua.7z.b64 miilua.7z`, Linux: `base64 -d miilua.7z.b64 > miilua.7z`.
The archive unpacks to the folder `miilua/`. Compare the SHA-256 with the table above.

## Keep the package current

The package is rebuilt after every finished work package that is pushed to `miilua`:

```
powershell -File C:\Claude\miilua-64\build.ps1 -Commit -Push
```

The script packs only a clean `miilua` whose `HEAD` equals `origin/main`, writes `miilua.7z.b64`, updates the table
above and commits only those two files. `build.ps1 -Check` tells whether the package is current (exit code 1 when it
is outdated). Requirements: Git, 7-Zip, Windows PowerShell 5.1 or PowerShell 7.
