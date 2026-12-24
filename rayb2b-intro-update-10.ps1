# RAY B2B: logo on the intro screen, no menu dots over it. Run inside the rayb2b folder.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
function Stop-Clean($m) { Write-Host "STOPPED: $m Nothing was changed."; exit 1 }
$cssPath = Join-Path $root 'assets/hero-dots.css'
if (-not (Test-Path $cssPath)) { Stop-Clean 'Run this inside the rayb2b folder.' }
if (-not (Test-Path (Join-Path $root 'assets/wp/logo.webp'))) { Stop-Clean 'assets/wp/logo.webp is missing.' }
$css = [IO.File]::ReadAllText($cssPath, $utf8)
if ($css.Contains('ray-intro-10')) { Stop-Clean 'This change is already applied.' }
if (-not $css.Contains('.ray-dots')) { Stop-Clean 'The menu dots change was not found.' }
[IO.File]::WriteAllText($cssPath, $css + $utf8.GetString([Convert]::FromBase64String('Ci8qIHJheS1pbnRyby0xMDogbG9nbyBtYXJrIG9uIHRoZSBpbnRybyBzY3JlZW4sIG1lbnUgZG90cyBzdGF5IHVuZGVybmVhdGggaXQgKi8KLnJheS1kb3RzIHsgei1pbmRleDogOSAhaW1wb3J0YW50OyB9Ci5mcmFtZXIta1JZWEYgLmZyYW1lci1keG5vemMgeyBkaXNwbGF5OiBmbGV4ICFpbXBvcnRhbnQ7IGZsZXgtZGlyZWN0aW9uOiByb3cgIWltcG9ydGFudDsgZmxleC13cmFwOiBub3dyYXAgIWltcG9ydGFudDsgYWxpZ24taXRlbXM6IGNlbnRlciAhaW1wb3J0YW50OyBqdXN0aWZ5LWNvbnRlbnQ6IGNlbnRlciAhaW1wb3J0YW50OyBnYXA6IDI0cHggIWltcG9ydGFudDsgd2lkdGg6IGF1dG8gIWltcG9ydGFudDsgfQouZnJhbWVyLWtSWVhGIC5mcmFtZXItZHhub3pjOjpiZWZvcmUgewogIC0taDogOTJweDsKICBjb250ZW50OiAiIjsgZmxleDogbm9uZTsgd2lkdGg6IGNhbGModmFyKC0taCkgKiAwLjk3MzMpOyBoZWlnaHQ6IHZhcigtLWgpOwogIGJhY2tncm91bmQ6IHVybCgvYXNzZXRzL3dwL2xvZ28ud2VicCkgbm8tcmVwZWF0OwogIGJhY2tncm91bmQtc2l6ZTogY2FsYyh2YXIoLS1oKSAqIDIuODgwNykgYXV0bzsKICBiYWNrZ3JvdW5kLXBvc2l0aW9uOiBjYWxjKHZhcigtLWgpICogLTAuMDc2MSkgY2FsYyh2YXIoLS1oKSAqIC0wLjAzMjkpOwogIGFuaW1hdGlvbjogcmF5LW1hcmstaW4gLjlzIGN1YmljLWJlemllciguMjIsMSwuMzYsMSkgYm90aDsKfQpAa2V5ZnJhbWVzIHJheS1tYXJrLWluIHsgZnJvbSB7IG9wYWNpdHk6IDA7IHRyYW5zZm9ybTogdHJhbnNsYXRlWSg2MHB4KTsgZmlsdGVyOiBibHVyKDEwcHgpOyB9IHRvIHsgb3BhY2l0eTogMTsgdHJhbnNmb3JtOiBub25lOyBmaWx0ZXI6IGJsdXIoMCk7IH0gfQpAbWVkaWEgKG1heC13aWR0aDogODA5Ljk4cHgpIHsgLmZyYW1lci1rUllYRiAuZnJhbWVyLWR4bm96YyB7IGdhcDogMTRweCAhaW1wb3J0YW50OyB9IC5mcmFtZXIta1JZWEYgLmZyYW1lci1keG5vemM6OmJlZm9yZSB7IC0taDogNTBweDsgfSB9Cg==')), $utf8)
Write-Host 'DONE'
Write-Host 'Nothing was committed or pushed.'
