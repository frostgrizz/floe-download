param(
    [Parameter(Mandatory = $true)]
    [string]$FilePath
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $FilePath -PathType Leaf)) {
    throw "File tidak ditemukan: $FilePath"
}

$file = Get-Item -LiteralPath $FilePath
$hash = Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256
$outputPath = Join-Path -Path $file.DirectoryName -ChildPath 'SHA256SUMS.txt'

"$($hash.Hash.ToLower())  $($file.Name)" | Set-Content -LiteralPath $outputPath -Encoding ascii
Write-Host "SHA-256 : $($hash.Hash.ToLower())"
Write-Host "Disimpan: $outputPath"
