param([string[]]$Mods, [int]$CapMB = 9000)
Set-Location "C:\Users\fresh prince\Desktop\coding\godel-monodromy\lean"
$env:LEAN_NUM_THREADS = "1"
$H = "..\boyd-cowork\explore\f345_code\lean-team\HEAVY.txt"
foreach ($m in $Mods) {
 for ($try = 1; $try -le 3; $try++) {
  $free = [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1KB)
  while ($free -lt 4000) { Start-Sleep 60; $free = [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1KB) }
  Add-Content $H "T6 $(Get-Date -Format HH:mm) build $m (try $try)"
  $out = "$env:TEMP\t6_$($m -replace '\.','_').log"
  $sw = [Diagnostics.Stopwatch]::StartNew()
  $p = Start-Process -FilePath lake -ArgumentList @("build", $m) -NoNewWindow -PassThru -RedirectStandardOutput $out -RedirectStandardError "$out.err"
  $peak = 0; $killed = ""
  while (-not $p.HasExited) {
    Start-Sleep 5
    $l = Get-CimInstance Win32_Process -Filter "name='lean.exe'" | Where-Object { $_.CommandLine -like "*BoydTeam*T6*" } | Select-Object -First 1
    $free = [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1KB)
    if ($l) { $ws = [int]($l.WorkingSetSize/1MB); if ($ws -gt $peak) { $peak = $ws }
      if ($ws -gt $CapMB -or $free -lt 800) { Stop-Process -Id $l.ProcessId -Force; $killed = " KILLED($ws MB, free $free)" } }
  }
  Add-Content $H "T6 done $(Get-Date -Format HH:mm)"
  $ok = (Select-String -Path $out -Pattern "Build completed successfully" -Quiet)
  "{0}: {1:N0} s, peak {2} MB, ok={3}{4} (try {5})" -f $m, $sw.Elapsed.TotalSeconds, $peak, $ok, $killed, $try
  if ($ok) { break }
  if (-not $killed) { Get-Content $out | Select-String "error" | Select-Object -First 5; break }
  Start-Sleep 120
 }
}
