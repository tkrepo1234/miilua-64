# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `6c01bf40238f41ac2085fea5d00f538a2358770b` | PRODUCT P86 (no backward compatibility, replaces the exception of P61 and the stored-form clauses of P82); S2-PLAN package COMPAT done, section 5 is the installation; RELEASES entry with what old data and addresses are no longer read, compatibility lines of the history rewritten; ROADMAP without the migrate command |
| Commit date | 2026-12-05T07:08:44+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 7,352,140 bytes, SHA-256 `a2cb6b1ebc01bdbb377721c6390feac48dc582ab35a1c050927335c77c6871dc` |
| `miilua.7z.b64` | 9,931,841 bytes, 128985 lines |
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
