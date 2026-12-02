param([string]$msg = "")
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($msg)) { $msg = "更新：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" }
git add -A
$changes = git status --porcelain
if ([string]::IsNullOrWhiteSpace($changes)) {
  Write-Host "[deploy] 没有检测到改动，跳过提交。"
} else {
  git commit -m $msg | Out-Null
}
git push origin main
if ($LASTEXITCODE -eq 0) {
  Write-Host "[deploy] 已推送到 GitHub，GitHub Pages 会自动重新构建并更新线上地址。"
} else {
  Write-Host "[deploy] 推送失败，请检查网络或 SSH 凭据。"
}
