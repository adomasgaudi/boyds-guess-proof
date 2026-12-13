# prio_watch.ps1 -- approved by the user (option b, via the coordinator): every 30 s, raise to AboveNormal the node.exe
# processes of THIS search only (command line contains "rigor_search.js" and ".W6.w", i.e. files of run_chunk6.sh).
# Touches no other process.  Stops when drive6n.sh has finished (log line "DRIVER6N FINISHED").  Log: prio_watch.log
$dir = "C:\Users\fresh prince\Desktop\coding\godel-monodromy\boyd-cowork\explore\f345_code\search"
while ($true) {
  foreach ($p in Get-CimInstance Win32_Process -Filter "Name='node.exe'") {
    if ($p.CommandLine -like "*rigor_search.js*" -and $p.CommandLine -like "*.W6.w*") {
      $gp = Get-Process -Id $p.ProcessId -ErrorAction SilentlyContinue
      if ($gp -and $gp.PriorityClass -ne 'AboveNormal') {
        try { $gp.PriorityClass = 'AboveNormal'; Add-Content "$dir\prio_watch.log" "$(Get-Date -Format 'MM-dd HH:mm:ss') AboveNormal pid $($p.ProcessId)" } catch {}
      }
    }
  }
  if (Select-String -Path "$dir\drive6.log" -Pattern "DRIVER6N FINISHED" -Quiet -ErrorAction SilentlyContinue) { break }
  Start-Sleep -Seconds 30
}
