# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `4c5eefd13bc446724a92e87b574890399e2b480e` | Same content despite a normalised XML declaration (package DECL): one rule in mii.content and Miilua.Common.DocumentContent with shared vectors; kit push, push --shared and diff, the workbench's save and import, the transport's compare form, write read back, diff equal and rollback treat a declaration MII stored without standalone="no" as the same; guide runtime fact, unverified assumption 58, ROADMAP 2.2 probe |
| Commit date | 2026-12-05T03:19:09+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 7,296,984 bytes, SHA-256 `fc57d615d0aad4f09c85c99b28aa4eef51ee5382253a6d3983652ac04554b0d1` |
| `miilua.7z.b64` | 9,857,330 bytes, 128018 lines |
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
