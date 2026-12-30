# APP installer for Windows.
#
#   irm https://raw.githubusercontent.com/OWNER/REPO/main/install.ps1 | iex
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/OWNER/REPO/main/install.ps1))) -Uninstall
#   ... -Uninstall -Purge     also remove settings and logs (your data is never removed)
#
# Installs per user (no admin): %LOCALAPPDATA%\Programs\APP, adds it to the user PATH (every new
# terminal: cmd, PowerShell, Windows Terminal), and a Start menu shortcut.
param([switch]$Uninstall, [switch]$Purge, [string]$Version = "latest")
$ErrorActionPreference = "Stop"
$Repo = "OWNER/REPO"
$Dir = Join-Path $env:LOCALAPPDATA "Programs\APP"
$Lnk = Join-Path ([Environment]::GetFolderPath("Programs")) "APP.lnk"

function Set-UserPath([string]$add, [string]$remove) {
  $p = [Environment]::GetEnvironmentVariable("Path", "User")
  $parts = @($p -split ";" | Where-Object { $_ -and $_ -ne $remove -and $_ -ne $add })
  if ($add) { $parts += $add }
  [Environment]::SetEnvironmentVariable("Path", ($parts -join ";"), "User")
}

if ($Uninstall) {
  Remove-Item -Recurse -Force $Dir, $Lnk -ErrorAction SilentlyContinue
  Set-UserPath "" $Dir
  if ($Purge) { Remove-Item -Recurse -Force (Join-Path $env:APPDATA "APP") -ErrorAction SilentlyContinue }
  Write-Host "Removed APP. Your data is untouched."
  return
}

$arch = if ([Environment]::Is64BitOperatingSystem) { "x64" } else { throw "Unsupported CPU" }
if ($Version -eq "latest") { $Version = (Invoke-RestMethod "https://api.github.com/repos/$Repo/releases/latest").tag_name }
$v = $Version.TrimStart("v")
$asset = "APP-$v-windows-$arch.zip"
$base = "https://github.com/$Repo/releases/download/$Version"
$tmp = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ([guid]::NewGuid()))
try {
  Write-Host "Downloading APP $Version…"
  Invoke-WebRequest "$base/$asset" -OutFile "$tmp\$asset"
  Invoke-WebRequest "$base/SHA256SUMS" -OutFile "$tmp\SHA256SUMS"
  $want = (Select-String -Path "$tmp\SHA256SUMS" -Pattern " $([regex]::Escape($asset))$").Line.Split(" ")[0]
  $got = (Get-FileHash "$tmp\$asset" -Algorithm SHA256).Hash.ToLower()
  if ($want -ne $got) { throw "Checksum mismatch; not installing." }
  Remove-Item -Recurse -Force $Dir -ErrorAction SilentlyContinue
  Expand-Archive "$tmp\$asset" -DestinationPath $Dir
  Set-UserPath $Dir ""
  $sh = (New-Object -ComObject WScript.Shell).CreateShortcut($Lnk)
  $sh.TargetPath = Join-Path $Dir "APP.exe"; $sh.Arguments = "app"; $sh.Save()
  Write-Host "Installed APP $Version to $Dir. Open a new terminal and run: APP --help"
} finally { Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue }
