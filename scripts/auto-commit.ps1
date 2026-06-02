# Blog Auto-Commit Watcher
# 监听 Obsidian 文章变更，自动 git commit + push
# 双击运行，最小化到后台；按 Ctrl+C 退出

$watchPath = "E:\obsidian-blog\blog\content\content\posts"
$repoPath  = "E:\obsidian-blog\blog"
$debounce  = 60

$timer = $null
$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $watchPath
$watcher.Filter = "*.md"
$watcher.IncludeSubdirectories = $true
$watcher.EnableRaisingEvents = $true
$watcher.NotifyFilter = [System.IO.NotifyFilters]::FileName -bor [System.IO.NotifyFilters]::LastWrite

$action = {
    if ($timer) { $timer.Dispose() }
    $timer = New-Object System.Timers.Timer
    $timer.Interval = $debounce * 1000
    $timer.AutoReset = $false
    $timer.Add_Elapsed({
        $t = Get-Date -Format "yyyy-MM-dd HH:mm"
        Set-Location $repoPath
        git add content/ 2>&1 | Out-Null
        git commit -m "auto: Obsidian update $t" 2>&1 | Out-Null
        git push origin main 2>&1 | Out-Null
        Write-Host "[$t] Auto-committed and pushed"
    })
    $timer.Start()
}

Register-ObjectEvent $watcher "Changed" -Action $action | Out-Null
Register-ObjectEvent $watcher "Created" -Action $action | Out-Null
Register-ObjectEvent $watcher "Renamed" -Action $action | Out-Null

Write-Host "Watching: $watchPath"
Write-Host "Auto-commit after ${debounce}s of inactivity"
Write-Host "Press Ctrl+C to stop"
while ($true) { Start-Sleep -Seconds 3600 }