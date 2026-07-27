# instalar.ps1 — Crea el acceso directo "Claude IA" en el escritorio

$ErrorActionPreference = "Stop"

# --- Verificar que Claude Code esté instalado ---
$claudePath = (Get-Command claude -ErrorAction SilentlyContinue)?.Source

if (-not $claudePath) {
    Write-Host ""
    Write-Host "  Claude Code no está instalado en este equipo." -ForegroundColor Yellow
    Write-Host "  Descargalo desde: https://claude.ai/download" -ForegroundColor Cyan
    Write-Host ""
    Read-Host "  Presioná Enter para salir"
    exit 1
}

# --- Rutas ---
$scriptDir  = Split-Path -Parent $MyInvocation.MyCommand.Definition
$iconPath   = Join-Path $scriptDir "assets\claude.ico"
$desktop    = [System.Environment]::GetFolderPath("Desktop")
$shortcut   = Join-Path $desktop "Claude IA.lnk"

# --- Crear acceso directo ---
$shell = New-Object -ComObject WScript.Shell
$lnk   = $shell.CreateShortcut($shortcut)

$lnk.TargetPath       = "cmd.exe"
$lnk.Arguments        = "/k claude"
$lnk.WorkingDirectory = $env:USERPROFILE
$lnk.IconLocation     = $iconPath
$lnk.Description      = "Abrir Claude Code"
$lnk.WindowStyle      = 1
$lnk.Save()

Write-Host ""
Write-Host "  Listo! El acceso directo 'Claude IA' ya está en tu escritorio." -ForegroundColor Green
Write-Host "  Hacé doble clic y Claude Code se abre al toque." -ForegroundColor Cyan
Write-Host ""
Read-Host "  Presioná Enter para cerrar"
