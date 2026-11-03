$ErrorActionPreference = 'Stop'
$auth = Get-Content "C:\Users\Administrator\AppData\Roaming\xdg.data\com.vercel.cli\auth.json" -Raw | ConvertFrom-Json
$tok = $auth.token
$team = 'team_VWW8PPJwzmL5ZiFKnkku6Pil'
$dep = 'dpl_4SCPfnGDDZvirYGEaWtfX2Lu8Anm'
$h = @{ Authorization = "Bearer $tok" }

$info = Invoke-RestMethod -Uri "https://api.vercel.com/v13/deployments/$dep`?teamId=$team&withGitInfo=true" -Headers $h -TimeoutSec 60
$files = Invoke-RestMethod -Uri "https://api.vercel.com/v13/deployments/$dep/files`?teamId=$team" -Headers $h -TimeoutSec 60

$log = @()
$log += 'NAME=' + $info.name
$log += 'URL=' + $info.url
$log += 'STATUS=' + $info.status
$log += 'TARGET=' + $info.target
$log += 'CREATED=' + $info.created
$log += 'READY_STATE=' + $info.readyState
$log += '---PROTECTION-FIELDS---'
$log += ('protection=' + (($info.protection | ConvertTo-Json -Compress -Depth 4)))
$log += ('deploymentProtection=' + (($info.deploymentProtection | ConvertTo-Json -Compress -Depth 4)))
$log += ('settings.protectionBypass=' + (($info.settings.protectionBypass | ConvertTo-Json -Compress -Depth 4)))

# Flatten file list
function Walk($node, $prefix) {
  foreach ($c in $node.children) {
    $p = if ($prefix) { "$prefix/$($c.name)" } else { $c.name }
    if ($c.type -eq 'directory') { Walk $c $p } else { $script:allFiles += $p }
  }
}
$script:allFiles = @()
Walk $files ''
$log += '---FILE-COUNT---'
$log += 'total=' + $allFiles.Count
$log += '---KEY-FILES---'
$wanted = @(
  'index.html','capabilities.html','oem-odm.html','product-carbon-full-brim.html',
  'product-kevlar-full-brim.html','product-custom-helmet.html','product-custom-helmet-development.html',
  'about.html','products.html','quality.html','certificates.html','resources.html','contact.html',
  'article-carbon-fiber-guide.html','privacy.html','terms.html','404.html','robots.txt','sitemap.xml','llms.txt','site.webmanifest',
  'assets/css/styles.css','assets/js/main.js',
  'assets/img/01-composite-material-preparation.webp',
  'assets/img/02-precision-composite-material-cutting.webp',
  'assets/img/03-helmet-shell-manual-layup.webp',
  'assets/img/04-semi-finished-helmet-shells.webp',
  'assets/img/05-defvor-helmet-production-line.webp',
  'assets/img/06-batch-helmet-shell-production.webp',
  'assets/img/kevlar-card-01-views.webp','assets/img/kevlar-card-05-oem.webp',
  'assets/documents/amfori-monitoring-summary.pdf','assets/documents/ce-icr-gpsr.pdf','assets/documents/iso-9001-certificate.pdf'
)
foreach ($w in $wanted) { $log += ("{0}`t{1}" -f $w, ($allFiles -contains $w)) }
$log += '---MUST-NOT-EXIST---'
foreach ($x in @('ACCIO-DEPLOYMENT.md','SEO-CONTENT-MAP.csv','_verify-deploy.ps1','_api-inspect.ps1','_api-inspect2.ps1','_api-inspect3.ps1','_probe2.ps1','_probe3.ps1')) {
  $log += ("{0}`t{1}" -f $x, ($allFiles -contains $x))
}
$log += '---ALL-FILES---'
$log += ($allFiles | Sort-Object) -join "`n"
$log | Set-Content -Encoding UTF8 "$env:TEMP\api3.txt"
Write-Output done
