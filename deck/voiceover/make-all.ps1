param([string]$ClipsDir, [string]$KokoroVoice = 'af_heart', [double]$Speed = 0.95, [switch]$Sapi, [switch]$WavsReady, [string]$Voice = 'Microsoft Zira Desktop')
# Renders one clip per slide id listed in <ClipsDir>\ids.txt (written by split.js). Silent: nothing is played.
# Default: Kokoro (kokoro-wav.mjs) writes every <id>.wav, then make-clip.ps1 turns each into <id>.png + <id>.mp4.
# -WavsReady: keep the <id>.wav files already there (e.g. re-levelled with LEVEL_ONLY=1) and only encode.
# -Sapi: skip Kokoro and use the old Windows voice -Voice instead (robotic; fallback only).
$ErrorActionPreference = 'Stop'
$ClipsDir = (Resolve-Path $ClipsDir).Path
if (-not ($Sapi -or $WavsReady)) {
  Get-ChildItem $ClipsDir -Filter *.wav | Remove-Item
  node (Join-Path $PSScriptRoot 'kokoro-wav.mjs') $ClipsDir $KokoroVoice $Speed
  if ($LASTEXITCODE -ne 0) { throw "kokoro-wav.mjs failed" }
}
$script = Join-Path $PSScriptRoot 'make-clip.ps1'
foreach ($id in (Get-Content (Join-Path $ClipsDir 'ids.txt'))) {
  $r = powershell -NoProfile -ExecutionPolicy Bypass -File $script -Voice $Voice `
    -TextFile (Join-Path $ClipsDir "$id.tts.txt") -Png (Join-Path $ClipsDir "$id.png") -Out (Join-Path $ClipsDir "$id.mp4")
  "$id $r"   # "None <seconds> <bytes>" = success
}
