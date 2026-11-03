$ErrorActionPreference = 'Stop'
$base = 'https://defvor-b2b-preview-3a60az08j-peterxball844-7907s-projects.vercel.app'
$log = @()
try {
  $r = Invoke-WebRequest -Uri "$base/capabilities.html" -UseBasicParsing -TimeoutSec 60 -MaximumRedirection 2
  $log += 'FINAL_STATUS=' + [int]$r.StatusCode
  foreach ($k in $r.Headers.Keys) { if ($k -match 'vercel|location|set-cookie|www|content-type|server|x-') { $log += "$k = $($r.Headers[$k])" } }
  $t = $r.Content -replace '[\r\n]+', ' '
  $log += 'TITLE_MATCH=' + [regex]::Match($t, '<title[^>]*>(.*?)</title>').Groups[1].Value
  $log += 'BODY_HAS_VERCEL_SSO=' + ($t -match 'vercel\.com/sso|Deployment Protection|deployment protection|vercel-auth|sso\.vercel|Team SSO|SSO')
  $log += 'BODY_HAS_DEFVOR=' + ($t -match 'DEFVOR|Helmet')
  $log += 'BODY_START=' + $t.Substring(0, [Math]::Min(300, $t.Length))
} catch {
  $log += 'EXC=' + $_.Exception.Message
  if ($_.Exception.Response) {
    $resp = $_.Exception.Response
    $log += 'HOP_STATUS=' + [int]$resp.StatusCode
    foreach ($h in $resp.Headers) { $log += "HOP_HEADER $h = " + $resp.Headers[$h] }
    $log += 'HOP_LOCATION=' + $resp.Headers['Location']
  }
}
$log | Set-Content -Encoding UTF8 "$env:TEMP\probe3.txt"
Write-Output done
