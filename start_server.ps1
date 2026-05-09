
param(
    [int]$Port = 8000,
    [string]$Directory = $PWD.Path
)

$ErrorActionPreference = "Stop"

function Test-PythonInstalled {
    try {
        $null = Get-Command python -ErrorAction Stop
        return $true
    }
    catch {
        return $false
    }
}

function Test-Python3Installed {
    try {
        $null = Get-Command python3 -ErrorAction Stop
        return $true
    }
    catch {
        return $false
    }
}

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "YDKB Keymap Builder - 本地服务器启动脚本" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

if (-not (Test-PythonInstalled) -and -not (Test-Python3Installed)) {
    Write-Host "错误: 未找到 Python。请先安装 Python。" -ForegroundColor Red
    Write-Host "下载地址: https://www.python.org/downloads/" -ForegroundColor Yellow
    Read-Host "按任意键退出..."
    exit 1
}

if (-not (Test-Path -Path $Directory)) {
    Write-Host "错误: 目录不存在: $Directory" -ForegroundColor Red
    Read-Host "按任意键退出..."
    exit 1
}

Set-Location -Path $Directory

Write-Host "服务器目录: $Directory" -ForegroundColor Green
Write-Host "服务端口: $Port" -ForegroundColor Green
Write-Host ""

$pythonCommand = if (Test-PythonInstalled) { "python" } else { "python3" }

Write-Host "正在启动 HTTP 服务器..." -ForegroundColor Cyan
Write-Host "服务器地址: http://localhost:$Port" -ForegroundColor Green
Write-Host ""
Write-Host "按 Ctrl+C 停止服务器" -ForegroundColor Yellow
Write-Host ""

try {
    & $pythonCommand -m http.server $Port
}
catch {
    Write-Host "启动服务器时发生错误: $_" -ForegroundColor Red
    Read-Host "按任意键退出..."
    exit 1
}
