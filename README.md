# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `91d1d1c2ce3251439d647f8c000ee7b318de1bd6` | Transport and workbench: UI report 8 (T32 pickers ignore the list of an earlier input, T33 jobs name their package, W44 Cancel ends the import's upload, W45 the export layout shows the source's projects instead of a target, W46 guide tells a missing page from a failed load) |
| Commit date | 2026-12-03T21:19:47+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 9,013,699 bytes, SHA-256 `9e81b6fc66166ed2639475020092d9653a0fb295642203beed94ef293d73e9f2` |
| `miilua.7z.b64` | 12,176,404 bytes, 158136 lines |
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
