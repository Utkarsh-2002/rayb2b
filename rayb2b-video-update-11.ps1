# RAY B2B: video background on the first screen. Run inside the rayb2b folder.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
function Stop-Clean($m) { Write-Host "STOPPED: $m Nothing was changed."; exit 1 }
$cssPath = Join-Path $root 'assets/hero-dots.css'
$jsPath = Join-Path $root 'assets/hero-dots.js'
if (-not (Test-Path $cssPath) -or -not (Test-Path $jsPath)) { Stop-Clean 'Run this inside the rayb2b folder.' }
$css = [IO.File]::ReadAllText($cssPath, $utf8)
$js = [IO.File]::ReadAllText($jsPath, $utf8)
if ($css.Contains('ray-video-11')) { Stop-Clean 'This change is already applied.' }
$videos = @(Get-ChildItem -LiteralPath $root -File | Where-Object { $_.Extension -eq '.mp4' })
$picked = @($videos | Where-Object { $_.Name -like '*Klickpin*' })
if ($picked.Count -eq 0) { $picked = $videos }
if ($picked.Count -ne 1) { Stop-Clean "Expected one .mp4 video in the rayb2b folder, found $($picked.Count)." }
Copy-Item -LiteralPath $picked[0].FullName -Destination (Join-Path $root 'assets/hero-video.mp4') -Force
[IO.File]::WriteAllText($cssPath, $css + $utf8.GetString([Convert]::FromBase64String('Ci8qIHJheS12aWRlby0xMTogdmlkZW8gYmFja2dyb3VuZCBvbiB0aGUgZmlyc3Qgc2NyZWVuICovCi5yYXktdmlkZW8geyBwb3NpdGlvbjogYWJzb2x1dGU7IGluc2V0OiAwOyB3aWR0aDogMTAwJTsgaGVpZ2h0OiAxMDAlOyBvYmplY3QtZml0OiBjb3Zlcjsgb2JqZWN0LXBvc2l0aW9uOiA1MCUgNTAlOyBwb2ludGVyLWV2ZW50czogbm9uZTsgfQpib2R5OmhhcyguZnJhbWVyLXgwZjV4eikgLmZyYW1lci14MGY1eHo6OmFmdGVyIHsgY29udGVudDogIiI7IHBvc2l0aW9uOiBhYnNvbHV0ZTsgaW5zZXQ6IDA7IHBvaW50ZXItZXZlbnRzOiBub25lOyBiYWNrZ3JvdW5kOiBsaW5lYXItZ3JhZGllbnQoOTBkZWcsIHJnYmEoMCwwLDAsLjYpLCByZ2JhKDAsMCwwLC4zKSA2MCUsIHJnYmEoMCwwLDAsLjI1KSk7IH0KQG1lZGlhIChtYXgtd2lkdGg6IDExOTkuOThweCkgeyBib2R5OmhhcyguZnJhbWVyLXgwZjV4eikgLmZyYW1lci14MGY1eHo6OmFmdGVyIHsgYmFja2dyb3VuZDogcmdiYSgwLDAsMCwuNDUpOyB9IH0KQG1lZGlhIChwcmVmZXJzLXJlZHVjZWQtbW90aW9uOiByZWR1Y2UpIHsgLnJheS12aWRlbyB7IGRpc3BsYXk6IG5vbmU7IH0gfQo=')), $utf8)
[IO.File]::WriteAllText($jsPath, $js + $utf8.GetString([Convert]::FromBase64String('Ci8qIHJheS12aWRlby0xMSAqLwooZnVuY3Rpb24gKCkgewogIGZ1bmN0aW9uIGFkZCgpIHsKICAgIHZhciBib3ggPSBkb2N1bWVudC5xdWVyeVNlbGVjdG9yKCcuZnJhbWVyLXgwZjV4eicpOwogICAgaWYgKCFib3ggfHwgYm94LnF1ZXJ5U2VsZWN0b3IoJy5yYXktdmlkZW8nKSkgcmV0dXJuOwogICAgdmFyIHYgPSBkb2N1bWVudC5jcmVhdGVFbGVtZW50KCd2aWRlbycpOwogICAgdi5jbGFzc05hbWUgPSAncmF5LXZpZGVvJzsKICAgIHYubXV0ZWQgPSB2LmRlZmF1bHRNdXRlZCA9IHYubG9vcCA9IHYuYXV0b3BsYXkgPSB2LnBsYXlzSW5saW5lID0gdHJ1ZTsKICAgIHYuc2V0QXR0cmlidXRlKCdtdXRlZCcsICcnKTsgdi5zZXRBdHRyaWJ1dGUoJ3BsYXlzaW5saW5lJywgJycpOyB2LnNldEF0dHJpYnV0ZSgnYXJpYS1oaWRkZW4nLCAndHJ1ZScpOwogICAgdi5zcmMgPSAnL2Fzc2V0cy9oZXJvLXZpZGVvLm1wNCc7CiAgICBib3guYXBwZW5kQ2hpbGQodik7CiAgICB2YXIgcCA9IHYucGxheSgpOyBpZiAocCkgcC5jYXRjaChmdW5jdGlvbiAoKSB7fSk7CiAgfQogIG5ldyBNdXRhdGlvbk9ic2VydmVyKGFkZCkub2JzZXJ2ZShkb2N1bWVudC5kb2N1bWVudEVsZW1lbnQsIHsgY2hpbGRMaXN0OiB0cnVlLCBzdWJ0cmVlOiB0cnVlIH0pOwogIGFkZCgpOwp9KSgpOwo=')), $utf8)
Write-Host "Video used: $($picked[0].Name)"
Write-Host 'DONE'
Write-Host 'Nothing was committed or pushed.'
