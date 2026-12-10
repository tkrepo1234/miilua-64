# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `79e3b3403db98254c4c0091794e212f815315e52` | Roadmap and guide: questions on Java 8 regular expressions, xsl:number and the text of a float that holds 1 / 0 as rows 45 to 47 of section 2.2 and unverified assumptions 78, 79 and 72 |
| Commit date | 2026-12-10T20:41:33+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 8,047,291 bytes, SHA-256 `efdee9b0c6338a621fbdf582696ef3eae25c3459f3a2f4eed18ef5a6a6d43f0c` |
| `miilua.7z.b64` | 10,870,905 bytes, 141181 lines |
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
