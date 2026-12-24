# RAY B2B: new pictures for the 4 service cards. Run inside the rayb2b folder.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
function Stop-Clean($m) { Write-Host "STOPPED: $m Nothing was changed."; exit 1 }

# Which picture goes on which card. To swap two, swap the file names here before running.
$cards = @(
  @{ Name = 'content-syndication'; Old = 'Qo5zCQwx5FpIxw'; File = 'charlesdeluvio-Lks7vei-eAg-unsplash.jpg'; Alt = 'Content syndication and demand generation' },
  @{ Name = 'account-based-marketing'; Old = '4fFepyo7PBp482'; File = 'pexels-fauxels-3184638.jpg'; Alt = 'Account-based marketing' },
  @{ Name = 'lead-generation'; Old = 'qHuhDzzpz3WGx3'; File = 'pexels-gustavo-fring-4872019.jpg'; Alt = 'MQL, HQL and BANT lead generation' },
  @{ Name = 'list-and-data'; Old = 'licdoxGyCWkGPf'; File = 'pexels-mikael-blomkvist-6476590.jpg'; Alt = 'Person reviewing a bar chart on a tablet at a desk' }
)

$folder = Join-Path $root 'assets/cdn/framerusercontent/sites'
if (-not (Test-Path $folder)) { Stop-Clean 'Run this inside the rayb2b folder.' }
$page = @(Get-ChildItem -Path $folder -Recurse -File -Filter 'iWYh*.mjs')
if ($page.Count -ne 1) { Stop-Clean 'The home page file was not found.' }
$code = [IO.File]::ReadAllText($page[0].FullName, $utf8)
if ($code.Contains('/assets/services/')) { Stop-Clean 'This change is already applied.' }

foreach ($c in $cards) {
  if (-not (Test-Path -LiteralPath (Join-Path $root "images/$($c.File)"))) { Stop-Clean "images/$($c.File) was not found." }
  $pattern = 'src:`/assets/cdn/framerusercontent/images/' + $c.Old + '[^`]*`,srcSet:`[^`]*`\},`[^`]*`'
  if (-not [regex]::IsMatch($code, $pattern)) { Stop-Clean "The old picture for $($c.Name) was not found." }
  $code = [regex]::Replace($code, $pattern, ('src:`/assets/services/' + $c.Name + '.jpg`},`' + $c.Alt + '`'))
}

$out = Join-Path $root 'assets/services'
New-Item -ItemType Directory -Force -Path $out | Out-Null
foreach ($c in $cards) {
  $from = Join-Path $root "images/$($c.File)"
  $to = Join-Path $out "$($c.Name).jpg"
  $resized = $false
  if (Get-Command sips -ErrorAction SilentlyContinue) {
    & sips -s format jpeg -s formatOptions 82 -Z 1600 $from --out $to | Out-Null
    $resized = ($LASTEXITCODE -eq 0)
  }
  if (-not $resized) { Copy-Item -LiteralPath $from -Destination $to -Force }
  Write-Host "$($c.Name): $($c.File)"
}
[IO.File]::WriteAllText($page[0].FullName, $code, $utf8)
Write-Host 'DONE'
Write-Host 'Nothing was committed or pushed.'
