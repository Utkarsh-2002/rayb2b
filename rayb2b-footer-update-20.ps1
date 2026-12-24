# RAY B2B: footer ray in the video orange. Run inside the rayb2b folder.
$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$path = Join-Path (Get-Location).Path 'assets/ray-type.css'
if (-not (Test-Path $path)) { Write-Host 'STOPPED: assets/ray-type.css not found. Run this inside the rayb2b folder, after update 19. Nothing was changed.'; exit 1 }
$css = [IO.File]::ReadAllText($path, $utf8)
if ($css.Contains('ray-footer-20')) { Write-Host 'STOPPED: This change is already applied. Nothing was changed.'; exit 1 }
[IO.File]::WriteAllText($path, $css + $utf8.GetString([Convert]::FromBase64String('Ci8qIHJheS1mb290ZXItMjA6IHRoZSByYXkgdXNlcyB0aGUgb3JhbmdlIHNhbXBsZWQgZnJvbSB0aGUgbWVudSB2aWRlbyAqLwpmb290ZXIgW2RhdGEtZnJhbWVyLW5hbWU9IkltYWdlIGNvbnRhaW5lciJdOjphZnRlciB7IGJhY2tncm91bmQ6ICNmMDYwMDYgIWltcG9ydGFudDsgfQpmb290ZXIgW2RhdGEtZnJhbWVyLW5hbWU9IkltYWdlIGNvbnRhaW5lciJdIGltZyB7IGZpbHRlcjogYnJpZ2h0bmVzcygyLjYpICFpbXBvcnRhbnQ7IH0KZm9vdGVyIFtkYXRhLWZyYW1lci1uYW1lPSJOYXZpZ2F0aW9uIHNlY3Rpb24iXSA+IGRpdjpmaXJzdC1jaGlsZCBwIHsgLS1mcmFtZXItdGV4dC1jb2xvcjogI2YwNjAwNjsgY29sb3I6ICNmMDYwMDYgIWltcG9ydGFudDsgfQo=')), $utf8)
Write-Host 'DONE'
Write-Host 'Nothing was committed or pushed.'
