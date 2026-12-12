param([string]$TextFile, [string]$Png, [string]$Out, [string]$Voice = 'Microsoft Zira Desktop')
# WAV + still PNG -> H.264 MP4 via Windows MediaComposition. Silent: nothing is played.
# If <Out>.wav already exists (written by kokoro-wav.mjs) it is used as is; otherwise the old
# Windows SAPI voice -Voice speaks -TextFile into it (fallback only, it sounds robotic).
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Speech
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$wav = [IO.Path]::ChangeExtension($Out, '.wav')
if (-not (Test-Path $wav)) {
$s = New-Object System.Speech.Synthesis.SpeechSynthesizer
$s.SelectVoice($Voice)   # throws if the voice is missing: never falls back to the system default
$s.Rate = 0
$fmt = New-Object System.Speech.AudioFormat.SpeechAudioFormatInfo 22050, ([System.Speech.AudioFormat.AudioBitsPerSample]::Sixteen), ([System.Speech.AudioFormat.AudioChannel]::Mono)
$s.SetOutputToWaveFile($wav, $fmt)
$s.Speak([IO.File]::ReadAllText($TextFile))
$s.SetOutputToNull(); $s.Dispose()
}

# Draw the still: dark tile, "Narration" top left, its length bottom left.
Add-Type -AssemblyName System.Drawing
$hdr = [IO.File]::ReadAllBytes($wav)
$byteRate = [BitConverter]::ToUInt32($hdr, 28)   # from the WAV header: 48000 for Kokoro (24 kHz), 44100 for SAPI
$secs = [math]::Round(($hdr.Length - 44) / $byteRate)
$len = '{0}:{1:00}' -f [math]::Floor($secs / 60), ($secs % 60)
$bmp = New-Object Drawing.Bitmap 640, 360
$g = [Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'
$g.Clear([Drawing.Color]::FromArgb(0x14, 0x15, 0x19))
$blue = New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(0x4a, 0xa8, 0xe0))
$ink = New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(0xec, 0xeb, 0xe6))
$muted = New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(0xa2, 0xa4, 0xac))
# Centre left empty: the Slides viewer draws its own play button there.
$g.FillRectangle($blue, 36, 40, 10, 64)
$g.DrawString("Narration", (New-Object Drawing.Font "Segoe UI", 44, ([Drawing.FontStyle]::Bold), ([Drawing.GraphicsUnit]::Pixel)), $ink, 60, 36)
$g.DrawString($len, (New-Object Drawing.Font "Segoe UI", 40, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)), $muted, 40, 284)
$g.Dispose(); $bmp.Save($Png, [Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()

$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | ? { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' })[0]
function Await($op, [Type]$t) { $task = $asTaskGeneric.MakeGenericMethod($t).Invoke($null, @($op)); $task.Wait(-1) | Out-Null; $task.Result }
$asTaskProg = ([System.WindowsRuntimeSystemExtensions].GetMethods() | ? { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperationWithProgress`2' })[0]
function AwaitP($op, [Type]$t, [Type]$p) { $task = $asTaskProg.MakeGenericMethod($t, $p).Invoke($null, @($op)); $task.Wait(-1) | Out-Null; $task.Result }

[Windows.Storage.StorageFile, Windows.Storage, ContentType = WindowsRuntime] | Out-Null
[Windows.Media.Editing.MediaComposition, Windows.Media.Editing, ContentType = WindowsRuntime] | Out-Null
[Windows.Media.Core.MediaStreamSource, Windows.Media.Core, ContentType = WindowsRuntime] | Out-Null
[Windows.Media.MediaProperties.MediaEncodingProfile, Windows.Media.MediaProperties, ContentType = WindowsRuntime] | Out-Null
[Windows.Media.Transcoding.TranscodeFailureReason, Windows.Media.Transcoding, ContentType = WindowsRuntime] | Out-Null

$wavFile = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($wav)) ([Windows.Storage.StorageFile])
$pngFile = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($Png)) ([Windows.Storage.StorageFile])
$bg = Await ([Windows.Media.Editing.BackgroundAudioTrack]::CreateFromFileAsync($wavFile)) ([Windows.Media.Editing.BackgroundAudioTrack])
$dur = $bg.OriginalDuration + [TimeSpan]::FromMilliseconds(600)
$clip = Await ([Windows.Media.Editing.MediaClip]::CreateFromImageFileAsync($pngFile, $dur)) ([Windows.Media.Editing.MediaClip])
$comp = New-Object Windows.Media.Editing.MediaComposition
[System.Collections.Generic.ICollection[Windows.Media.Editing.MediaClip]].GetMethod("Add").Invoke($comp.Clips, @($clip)) | Out-Null
[System.Collections.Generic.ICollection[Windows.Media.Editing.BackgroundAudioTrack]].GetMethod("Add").Invoke($comp.BackgroundAudioTracks, @($bg)) | Out-Null
$dir = Await ([Windows.Storage.StorageFolder]::GetFolderFromPathAsync([IO.Path]::GetDirectoryName($Out))) ([Windows.Storage.StorageFolder])
$outFile = Await ($dir.CreateFileAsync([IO.Path]::GetFileName($Out), [Windows.Storage.CreationCollisionOption]::ReplaceExisting)) ([Windows.Storage.StorageFile])
$prof = [Windows.Media.MediaProperties.MediaEncodingProfile]::CreateMp4([Windows.Media.MediaProperties.VideoEncodingQuality]::Vga)
$prof.Video.Width = 640; $prof.Video.Height = 360
$prof.Video.Bitrate = 150000
$prof.Video.FrameRate.Numerator = 5; $prof.Video.FrameRate.Denominator = 1
$r = AwaitP ($comp.RenderToFileAsync($outFile, [Windows.Media.Editing.MediaTrimmingPreference]::Fast, $prof)) ([Windows.Media.Transcoding.TranscodeFailureReason]) ([double])
"$r " + $dur.TotalSeconds + " " + (Get-Item $Out).Length
