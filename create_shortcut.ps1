$ErrorActionPreference = "Stop"

$AppDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$IconPath = Join-Path $AppDir "app_icon.ico"
$ExePath = Join-Path $AppDir "dist\SpotifyAlarmClock.exe"
$PythonwPath = Join-Path $AppDir ".venv\Scripts\pythonw.exe"
$MainPyPath = Join-Path $AppDir "main.py"

if (Test-Path $ExePath) {
    $TargetPath = $ExePath
    $Arguments = ""
} else {
    $TargetPath = $PythonwPath
    $Arguments = "`"$MainPyPath`""
}

$WshShell = New-Object -ComObject WScript.Shell

$DesktopDir = [Environment]::GetFolderPath("Desktop")
$StartMenuDir = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs"

$ShortcutPaths = @(
    (Join-Path $DesktopDir "Spotify Alarm Clock.lnk"),
    (Join-Path $StartMenuDir "Spotify Alarm Clock.lnk")
)

foreach ($LnkPath in $ShortcutPaths) {
    $Shortcut = $WshShell.CreateShortcut($LnkPath)
    $Shortcut.TargetPath = $TargetPath
    $Shortcut.Arguments = $Arguments
    $Shortcut.WorkingDirectory = $AppDir
    $Shortcut.Description = "Đồng hồ báo thức phát nhạc Spotify cho Windows"
    if (Test-Path $IconPath) {
        $Shortcut.IconLocation = "$IconPath,0"
    }
    $Shortcut.Save()
    Write-Output "Created: $LnkPath"
}
