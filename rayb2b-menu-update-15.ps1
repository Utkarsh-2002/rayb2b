# RAY B2B: white menu with an orange animation. Run inside the rayb2b folder.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
function Stop-Clean($m) { Write-Host "STOPPED: $m Nothing was changed."; exit 1 }
$cssPath = Join-Path $root 'assets/hero-dots.css'
$jsPath = Join-Path $root 'assets/hero-dots.js'
if (-not (Test-Path $cssPath) -or -not (Test-Path $jsPath)) { Stop-Clean 'Run this inside the rayb2b folder.' }
$css = [IO.File]::ReadAllText($cssPath, $utf8)
$js = [IO.File]::ReadAllText($jsPath, $utf8)
if ($css.Contains('ray-menu-15')) { Stop-Clean 'This change is already applied.' }
$oldVideo = 'aria-hidden="true" src="/assets/hero-video-rays.mp4"></video>'
$oldFocus = 'close.focus({ preventScroll: true });'
if (-not $js.Contains($oldVideo) -or -not $js.Contains($oldFocus)) { Stop-Clean 'Run rayb2b-menu-update-14.ps1 first.' }
$video = Join-Path $root 'ray-orange.mp4'
if (-not (Test-Path $video)) { Stop-Clean 'Put ray-orange.mp4 in the rayb2b folder first.' }
Move-Item -LiteralPath $video -Destination (Join-Path $root 'assets/menu-video-orange.mp4') -Force
$js = $js.Replace($oldVideo, 'aria-hidden="true" src="/assets/menu-video-orange.mp4"></video>')
# open without drawing a focus ring round the close button
$js = $js.Replace($oldFocus, "m.tabIndex = -1; m.focus({ preventScroll: true });")
$js = $js.Replace('if (e.shiftKey && document.activeElement === first)', 'if (e.shiftKey && (document.activeElement === first || document.activeElement === m))')
[IO.File]::WriteAllText($jsPath, $js, $utf8)
[IO.File]::WriteAllText($cssPath, $css + $utf8.GetString([Convert]::FromBase64String('Ci8qIHJheS1tZW51LTE1OiB3aGl0ZSBtZW51IHdpdGggb3JhbmdlIGFjY2VudHMgKi8KLnJheS1tZW51IHsgYmFja2dyb3VuZDogcmdiYSg4LDEwLDIwLC40Mik7IG91dGxpbmU6IG5vbmU7IH0KLnJheS1tZW51LXBhbmVsIHsgYmFja2dyb3VuZDogI2ZmZjsgYm9yZGVyLWNvbG9yOiByZ2JhKDAsMCwwLC4wNik7IGNvbG9yOiAjMTExOyBib3gtc2hhZG93OiAwIDMwcHggODBweCByZ2JhKDAsMCwwLC4zNSk7IH0KLnJheS1tZW51IGgzIHsgY29sb3I6ICNkOTRhMDA7IH0KLnJheS1tZW51IGEgeyBjb2xvcjogIzExMTsgfQoucmF5LW1lbnUgbGkgYTpob3ZlciwgLnJheS1tZW51LWZvb3QgYTpob3ZlciB7IGNvbG9yOiAjZDk0YTAwOyB9Ci5yYXktbWVudS1mb290IHsgYm9yZGVyLXRvcC1jb2xvcjogcmdiYSgwLDAsMCwuMTIpOyB9Ci5yYXktbWVudS1mb290IGEgeyBjb2xvcjogcmdiYSgwLDAsMCwuNTUpOyB9Ci5yYXktbWVudSBhLnJheS1tZW51LWNhcmQsIC5yYXktbWVudSBhLnJheS1tZW51LWNhcmQ6aG92ZXIgeyBjb2xvcjogI2ZmZjsgYmFja2dyb3VuZDogI2UyNTQwMDsgfQoucmF5LW1lbnUtY2FyZCB2aWRlbyB7IG9iamVjdC1wb3NpdGlvbjogNTAlIDUwJTsgfQoucmF5LW1lbnUtY2FyZCBzcGFuIHsgYmFja2dyb3VuZDogbGluZWFyLWdyYWRpZW50KHRyYW5zcGFyZW50LCByZ2JhKDkwLDI1LDAsLjg1KSk7IH0KLnJheS1tZW51LWNsb3NlIHsgYmFja2dyb3VuZDogI2ZmZjsgYm9yZGVyLWNvbG9yOiAjZmZmOyBjb2xvcjogIzExMTsgfQoucmF5LW1lbnUtY2xvc2U6Zm9jdXMtdmlzaWJsZSwgLnJheS1tZW51IGE6Zm9jdXMtdmlzaWJsZSB7IG91dGxpbmU6IDJweCBzb2xpZCAjZmY1YTAwOyBvdXRsaW5lLW9mZnNldDogM3B4OyB9Cg==')), $utf8)
Write-Host 'DONE'
Write-Host 'Nothing was committed or pushed.'
