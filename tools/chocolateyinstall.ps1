
$ErrorActionPreference = 'Stop';
$env:DOTNET_ngen = 0
$env:COMPlus_ngen = 0
Get-Process -Name "ngen" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
$url        = 'https://github.com/Votry/VideoPsalm/releases/download/v1.29.0/VideoPsalmInstall_1_29.msi'
$checksum      = '81D64EE808F7E8AF6155DE609E84BD14E0EC97E57129728126D4773308B61822'
$checksumType  = 'sha256'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'msi'
  url           = $url
  checksum      = $checksum
  checksumType  = $checksumType
  silentArgs    = "/qn /norestart"
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs

Get-Process -Name "ngen" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue

















