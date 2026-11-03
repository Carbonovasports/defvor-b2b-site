$ErrorActionPreference = 'Stop'
$auth = Get-Content "C:\Users\Administrator\AppData\Roaming\xdg.data\com.vercel.cli\auth.json" -Raw | ConvertFrom-Json
$tok = $auth.token
$team = 'team_VWW8PPJwzmL5ZiFKnkku6Pil'
$dep = '4SCPfnGDDZvirYGEaWtfX2Lu8Anm'
$h = @{ Authorization = "Bearer $tok" }
$log = @()

function TryGet($uri) {
  try {
    $r = Invoke-RestMethod -Uri $uri -Headers $h -TimeoutSec 60
    return $r
  } catch {
    $body = $_.Exception.Message
    return "ERR: $body"
  }
}

# Try variants
$v1 = TryGet "https://api.vercel.com/v13/deployments/$dep`?teamId=$team"
$v2 = TryGet "https://api.vercel.com/v13/deployments/$dep"
$v3 = TryGet "https://api.vercel.com/v6/deployments/$dep`?teamId=$team"

$log += 'V1=' + (($v1 | ConvertTo-Json -Compress -Depth 3))
$log += 'V2=' + (($v2 | ConvertTo-Json -Compress -Depth 3))
$log += 'V3=' + (($v3 | ConvertTo-Json -Compress -Depth 3))

# List recent deployments of the project
$lst = TryGet "https://api.vercel.com/v6/projects/defvor-b2b-preview/deployments`?teamId=$team&limit=3"
$log += 'LIST=' + (($lst | ConvertTo-Json -Compress -Depth 4))

$log | Set-Content -Encoding UTF8 "$env:TEMP\api2.txt"
Write-Output done
