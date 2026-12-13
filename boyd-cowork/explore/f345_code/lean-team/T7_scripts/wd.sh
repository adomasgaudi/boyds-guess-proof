# Watchdog: kill any of MY lean processes (T7 modules) above 6.5 GB; log peaks.
LOG="/c/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad/wd.log"
while true; do
  powershell.exe -NoProfile -Command "\$ps=Get-CimInstance Win32_Process -Filter \"name='lean.exe'\" | ? { \$_.CommandLine -like '*BoydTeam\T7\*' }; foreach (\$p in \$ps) { \$g=[math]::Round(\$p.WorkingSetSize/1GB,2); if (\$p.WorkingSetSize -gt 6.5GB) { Stop-Process -Id \$p.ProcessId -Force; \"KILLED \$g \" + \$p.CommandLine.Substring(\$p.CommandLine.Length-60) } elseif (\$g -gt 5) { \"high \$g \" + \$p.CommandLine.Substring(\$p.CommandLine.Length-60) } }" | tr -d '\r' | while read l; do [ -n "$l" ] && echo "$(date +%H:%M:%S) $l" >> "$LOG"; done
  sleep 5
done
