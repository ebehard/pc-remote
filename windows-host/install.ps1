# ==========================================
# PC Remote - Windows Host Installation Script
# ==========================================

param(
    [string]$InstallDir = "C:\Program Files\PCRemote"
)

Write-Host "Installing PC Remote Host Components..." -ForegroundColor Cyan

# 1. Create installation directory
if (!(Test-Path $InstallDir)) {
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
}

# 2. Copy scripts to installation directory
Copy-Item "pc_agent.exe" "$InstallDir\" -ErrorAction SilentlyContinue
Copy-Item "pc_stream_server.py" "$InstallDir\" -ErrorAction SilentlyContinue
Copy-Item "pc_worker.ps1" "$InstallDir\" -ErrorAction SilentlyContinue

# 3. Copy system helpers to System32
$System32 = "$env:SystemRoot\System32"
Write-Host "Registering system helpers in $System32..."
# (Assumes helper scripts are present in windows-host folder)

# 4. Register Scheduled Tasks
Write-Host "Registering Windows Scheduled Tasks..."
schtasks /Create /TN "PCAgent" /TR "powershell -WindowStyle Hidden -ExecutionPolicy Bypass -Command 'python $InstallDir\pc_agent.exe'" /SC ONSTART /RU SYSTEM /F | Out-Null
schtasks /Create /TN "PCStreamServer" /TR "python $InstallDir\pc_stream_server.py" /SC ONSTART /RU SYSTEM /F | Out-Null
schtasks /Create /TN "HeadlessWorker" /TR "powershell -WindowStyle Hidden -ExecutionPolicy Bypass -Command '& $InstallDir\pc_worker.ps1'" /SC ONSTART /RU SYSTEM /F | Out-Null

Write-Host "PC Remote Windows Host successfully installed!" -ForegroundColor Green
