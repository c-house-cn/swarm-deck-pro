$ErrorActionPreference = 'SilentlyContinue'
$appDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$htmlPath = Join-Path $appDir 'index.html'
$desktop = [Environment]::GetFolderPath('Desktop')
$lnkPath = Join-Path $desktop '24工位蜂群述职PPT生成器.lnk'

# Find Edge or Chrome for crisp borderless desktop widget mode
$browser = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe" }
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe" }

$wsh = New-Object -ComObject WScript.Shell
$sc = $wsh.CreateShortcut($lnkPath)
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  $sc.TargetPath = $browser
  $sc.Arguments = "--app=`"$fileUri`" --window-size=1280,820"
} else {
  $sc.TargetPath = $htmlPath
}
$sc.WorkingDirectory = $appDir
$sc.Description = '输入汇报主题，24只分工AI鼠标蜂群在舞台现场拼装高审美去AI味Bento卡片与数据图表的汇报Deck'
$sc.Save()

Write-Output "✅ 已成功部署【24工位蜂群述职PPT生成器】到电脑桌面：$lnkPath"
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  Start-Process -FilePath $browser -ArgumentList "--app=`"$fileUri`" --window-size=1280,820"
} else {
  Start-Process $htmlPath
}
