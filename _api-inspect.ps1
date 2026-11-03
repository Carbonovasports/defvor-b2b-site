$ErrorActionPreference = 'Stop'
$auth = Get-Content "C:\Users\Administrator\AppData\Roaming\xdg.data\com.vercel.cli\auth.json" -Raw | ConvertFrom-Json
$tok = $auth.token
$team = 'team_VWW8PPJwzmL5ZiFKnkku6Pil'
$dep = '4SCPfnGDDZvirYGEaWtfX2Lu8Anm'
$h = @{ Authorization = "Bearer $tok" }

$info = Invoke-RestMethod -Uri "https://api.vercel.com/v13/deployments/$dep`?teamId=$team&withGitInfo=true" -Headers $h -TimeoutSec 60
$files = Invoke-RestMethod -Uri "https://api.vercel.com/v13/deployments/$dep/files`?teamId=$team" -Headers $h -TimeoutSec 60

$log = @()
$log += 'NAME=' + $info.name
$log += 'URL=' + $info.url
$log += 'STATUS=' + $info.status
$log += 'TARGET=' + $info.target
$log += 'CREATED=' + $info.created
$log += 'BUILD_ENV=' + ($info.build.env | Out-String).Trim()
$log += '---PROTECTION---'
$log += ('protection field = ' + (($info.protection | ConvertTo-Json -Compress)))
$log += ('deploymentProtection = ' + (($info.deploymentProtection | ConvertTo-Json -Compress)))
$log += '---FILES---'
foreach ($f in $files) {
  $log += ("{0}`t{1}`t{2}" -f $f.path, $f.size, $f.type)
}
$log | Set-Content -Encoding UTF8 "$env:TEMP\api-inspect.txt"
Write-Output done
