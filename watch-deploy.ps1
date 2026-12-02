# 监听 index.html 的改动，改动后自动提交并推送 -> GitHub Pages 自动重新部署。
# 用法：在 PowerShell 中运行  powershell -ExecutionPolicy Bypass -File .\watch-deploy.ps1
Set-Location $PSScriptRoot
$fsw = New-Object System.IO.FileSystemWatcher
$fsw.Path = $PSScriptRoot
$fsw.Filter = "index.html"
$fsw.NotifyFilter = [System.IO.NotifyFilters]::LastWrite -bor [System.IO.NotifyFilters]::Size
$fsw.EnableRaisingEvents = $true
$action = {
  Start-Sleep -Milliseconds 1500   # 防抖：等待文件写入完成
  & "$PSScriptRoot\deploy.ps1" -msg ("自动部署：" + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
}
Register-ObjectEvent $fsw Changed -Action $action | Out-Null
Write-Host "[watch] 正在监听 index.html 的改动，保存后会自动推送部署。按 Ctrl+C 退出。"
while ($true) { Start-Sleep -Seconds 5 }
