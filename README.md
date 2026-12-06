# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `beac0ca9e18e0c88073e51e7e05f49b95ce57246` | Docs for 1.0 readers checked against the code: TRANSPORT.md install, rights, backup, update and rollback; workbench, shortcuts, quick guide, web serve, playbook, kit docs index; ROADMAP S6 items 1 and 2 |
| Commit date | 2026-12-06T19:59:32+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 7,521,348 bytes, SHA-256 `0babcd93bb807e2951f495ddfcee9d8b0bc72a8a36d437985824c6643089bd39` |
| `miilua.7z.b64` | 10,160,418 bytes, 131954 lines |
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
