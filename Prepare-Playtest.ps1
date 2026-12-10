$ErrorActionPreference = 'Stop'
$folder = Join-Path $PSScriptRoot 'texture-packs/hd-runtime-4x'
$pack = Join-Path $folder 'textures.vkhd'
$expected = '83895ec791ead041e3632694498f1a6ef4d72166337156c6b7b36f8fd76ccd64'
if (Test-Path -LiteralPath $pack) {
    if ((Get-FileHash -LiteralPath $pack).Hash -eq $expected) { Write-Output 'Playtest is ready.'; return }
    throw 'An existing texture pack differs from the release. Move it aside before preparing this copy.'
}
$temp = Join-Path $folder ([guid]::NewGuid().ToString() + '.tmp')
try {
    $out = [IO.File]::Open($temp, 'CreateNew')
    try {
        foreach ($number in 1,2) {
            $inputFile = [IO.File]::OpenRead("$pack.part$number")
            try { $inputFile.CopyTo($out) } finally { $inputFile.Dispose() }
        }
    } finally { $out.Dispose() }
    if ((Get-FileHash -LiteralPath $temp).Hash -ne $expected) { throw 'Texture pack verification failed. Run git lfs pull and retry.' }
    [IO.File]::Move($temp, $pack)
    Write-Output 'Playtest is ready.'
} finally {
    if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp }
}
