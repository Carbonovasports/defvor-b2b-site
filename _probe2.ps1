$ErrorActionPreference = 'Stop'
$base = 'https://defvor-b2b-preview-3a60az08j-peterxball844-7907s-projects.vercel.app'
$r = Invoke-WebRequest -Uri "$base/capabilities.html" -UseBasicParsing -TimeoutSec 60 -MaximumRedirection 0
$out = @()
foreach ($k in $r.Headers.Keys) {
  $out += "$k = $($r.Headers[$k])"
}
$bodyStart = $r.Content.Substring(0, [Math]::Min(600, $r.Content.Length))
$bodyStart = $bodyStart -replace '[\r\n]+', ' '
@(
  'STATUS=' + [int]$r.StatusCode,
  '---HEADERS---',
  ($out -join "`n"),
  '---BODY-START---',
  $bodyStart
) | Set-Content -Encoding UTF8 "$env:TEMP\probe2.txt"
Write-Output done
