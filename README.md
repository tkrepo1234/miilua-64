# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `7c198494c324d52bfec79145e0ab6fd77c258e22` | Docs: S2-PLAN rows W44 to W46, T32 and T33 from UI report 8 (package F8) |
| Commit date | 2026-12-03T19:36:23+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 8,981,246 bytes, SHA-256 `b1b5f5e3cbd723e8647fa3f33b12d58fb1b6ea56197afbf7ed97e04a0d97140f` |
| `miilua.7z.b64` | 12,132,562 bytes, 157566 lines |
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
