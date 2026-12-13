param([string]$pattern, [int]$limitGB, [string]$log)
$peak = 0
while ($true) {
  $ps = Get-CimInstance Win32_Process -Filter "name='lean.exe'" | Where-Object { $_.CommandLine -like "*$pattern*" }
  foreach ($p in $ps) {
    $gb = $p.WorkingSetSize / 1GB
    if ($gb -gt $peak) { $peak = $gb; Set-Content -Path $log -Value ("peak {0:N2} GB" -f $peak) }
    if ($gb -gt $limitGB) { Stop-Process -Id $p.ProcessId -Force; Add-Content -Path $log -Value ("KILLED at {0:N2} GB" -f $gb) }
  }
  Start-Sleep -Seconds 3
}
