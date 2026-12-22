# Home page: hero fonts match the rest of the site. Run inside the rayb2b folder, after rayb2b-hero-update-5.ps1.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
function Stop-Clean($m) { Write-Host "STOPPED: $m Nothing was changed." -ForegroundColor Red; exit 1 }
$cssPath = Join-Path $root 'assets/hero-dots.css'
if (-not (Test-Path $cssPath)) { Stop-Clean 'Run this inside the rayb2b folder.' }
$css = [IO.File]::ReadAllText($cssPath, $utf8)
if ($css.Contains('ray-hero-6')) { Stop-Clean 'This change is already applied.' }
if (-not $css.Contains('ray-hero-5')) { Stop-Clean 'Run rayb2b-hero-update-5.ps1 first.' }
$add = $utf8.GetString([Convert]::FromBase64String('Ci8qIHJheS1oZXJvLTY6IGhlcm8gdHlwZSBtYXRjaGVzIHRoZSByZXN0IG9mIHRoZSBzaXRlICovCi5yYXktY29weSAucmF5LWxlYWQsIC5yYXktc3RhdHMgaDMgeyBmb250LWZhbWlseTogIkNsYXNoIEdyb3Rlc2siLCBzYW5zLXNlcmlmOyBmb250LXdlaWdodDogNjAwOyB0ZXh0LXRyYW5zZm9ybTogdXBwZXJjYXNlOyB9Ci5yYXktY29weSAucmF5LWxlYWQgeyBmb250LXNpemU6IDI4cHg7IGxpbmUtaGVpZ2h0OiAxOyBsZXR0ZXItc3BhY2luZzogLjAxZW07IH0KLnJheS1jb3B5IC5yYXktbGVhZCBiciB7IGRpc3BsYXk6IG5vbmU7IH0KLnJheS1zdGF0cyBoMyB7IGZvbnQtc2l6ZTogMjRweDsgbGluZS1oZWlnaHQ6IDI0cHg7IGxldHRlci1zcGFjaW5nOiAuMDFlbTsgfQoucmF5LXN0YXRzIHAgeyBmb250LWZhbWlseTogIkludGVyIERpc3BsYXkiLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDE2cHg7IGZvbnQtd2VpZ2h0OiA1MDA7IGxpbmUtaGVpZ2h0OiAyNHB4OyBsZXR0ZXItc3BhY2luZzogLjAxZW07IH0KYm9keTpoYXMoLmZyYW1lci14MGY1eHopIC5yYXktbGFiZWwgeyBmb250OiA2MDAgMTRweC8xNnB4ICJHZWlzdCBNb25vIiwgbW9ub3NwYWNlOyB0ZXh0LXRyYW5zZm9ybTogdXBwZXJjYXNlOyBsZXR0ZXItc3BhY2luZzogLjA1ZW07IH0KQG1lZGlhIChtaW4td2lkdGg6IDEyMDBweCkgewogIGJvZHk6aGFzKC5mcmFtZXIteDBmNXh6KSAucmF5LWNvcHkgeyB3aWR0aDogNjIwcHg7IHRvcDogNTB2aDsgdHJhbnNmb3JtOiB0cmFuc2xhdGVZKC01MCUpOyB9CiAgLnJheS1jb3B5IC5yYXktbGVhZCB7IGZvbnQtc2l6ZTogNDBweDsgbGluZS1oZWlnaHQ6IDQwcHg7IHdoaXRlLXNwYWNlOiBub3JtYWw7IH0KfQo='))
[IO.File]::WriteAllText($cssPath, $css + $add, $utf8)
Write-Host 'DONE' -ForegroundColor Green
Write-Host 'Nothing was committed or pushed.'
