# miilua-64

The whole `miilua` repository as one text file: `miilua.7z.b64` is a 7-Zip archive (level ultra) of `miilua` at one
commit, written as Base64 with 76 characters per line. One text file is easier to copy than the folder tree.

## Package

<!-- package:start -->
| | |
|---|---|
| Source commit: `32dd9b0b82361c9aa446239e53004614eff2dd4a` | Server tests without timing races (round 2 root build): the host's stop test waits for the flood instead of 300 ms and asserts the stop ended idle, the queue test waits for the queued request; a job's waiters go on only once its end is in the history; one test listener helper in the transport tests that takes a new listener per attempt (a failed Start closed the reused one) |
| Commit date | 2026-12-05T05:37:57+01:00 |
| Tags on the commit | none |
| `miilua.7z` | 7,313,883 bytes, SHA-256 `940cd9320c316838cddbd4b474474c5fb799ec006f8251b8cf8ab111e745ea8c` |
| `miilua.7z.b64` | 9,880,158 bytes, 128314 lines |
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
