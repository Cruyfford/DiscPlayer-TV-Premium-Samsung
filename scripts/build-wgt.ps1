param([Parameter(Mandatory=$true)][string]$Profile,[string]$Tizen="C:\tizen-studio\tools\ide\bin\tizen.bat")
$ErrorActionPreference="Stop"
$root=Split-Path $PSScriptRoot -Parent
if (!(Test-Path $Tizen)) { throw "Install Tizen Studio TV SDK or pass -Tizen path." }
& $Tizen build-web -- "$root\tizen"
if ($LASTEXITCODE -ne 0) { throw "Tizen build failed" }
& $Tizen package -t wgt -s $Profile -- "$root\tizen\.buildResult"
if ($LASTEXITCODE -ne 0) { throw "Signing failed. Check Samsung TV certificate profile." }
$wgt=Get-ChildItem "$root\tizen\.buildResult" -Filter *.wgt | Select-Object -First 1
if (!$wgt) { throw "No WGT produced" }
New-Item -ItemType Directory -Force "$root\dist" | Out-Null
Copy-Item $wgt.FullName "$root\dist\DiscPlayer-TV-Premium.wgt" -Force
Write-Host "Built dist\DiscPlayer-TV-Premium.wgt"
