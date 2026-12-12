# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `c472dcf79c694f17222f899268428967a29de592` | Docs: release note of the guide search benchmark |
| Commit date | 2026-12-12T08:13:24+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 8,475,956 bytes, SHA-256 `a165394811de84d5e8be87aa768cfb0ee0dbb8966d9a4557a00ec6cf3aa5c67f` |
| `miilua.7z.b64` | 11,449,977 bytes, 148701 lines |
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
