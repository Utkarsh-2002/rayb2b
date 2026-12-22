# Home page: light black overlay on the background. Run inside the rayb2b folder, after rayb2b-hero-update-4.ps1.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
function Stop-Clean($m) { Write-Host "STOPPED: $m Nothing was changed." -ForegroundColor Red; exit 1 }
$cssPath = Join-Path $root 'assets/hero-dots.css'
if (-not (Test-Path $cssPath)) { Stop-Clean 'Run this inside the rayb2b folder.' }
$css = [IO.File]::ReadAllText($cssPath, $utf8)
if ($css.Contains('ray-hero-5')) { Stop-Clean 'This change is already applied.' }
if (-not $css.Contains('ray-hero-4')) { Stop-Clean 'Run rayb2b-hero-update-4.ps1 first.' }
$add = "`n/* ray-hero-5: black overlay, change 0.25 to make it lighter or darker */`n.framer-x0f5xz { background-image: linear-gradient(rgba(0,0,0,0.25), rgba(0,0,0,0.25)), url(/assets/hero-wave-4k.jpg); background-position: 65% 50%; background-size: cover; }`n"
[IO.File]::WriteAllText($cssPath, $css + $add, $utf8)
Write-Host 'DONE' -ForegroundColor Green
Write-Host 'Nothing was committed or pushed.'
