# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `95194a55f1db2b7be863c22290aea144a25ea75e` | Docs: RELEASES entries of package R11a (review 11) and package SB (scan time budget, P80); TRANSPORT.md, PRODUCT.md and S2-PLAN package K name the real pacing (512 KB/s and 1024 objects/s per system) and the budget; S2-PLAN SB and L17 done; backlog counts of XP and the total recounted; a stale comment on the request body |
| Commit date | 2026-12-04T21:05:58+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 9,080,766 bytes, SHA-256 `d15595d6812b362ca4209c93555c7fec408b9d86b97af4db510595646831e447` |
| `miilua.7z.b64` | 12,267,000 bytes, 159312 lines |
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
