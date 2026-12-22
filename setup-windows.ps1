# Tlacuilo · Windows setup
# Installs the GTK runtime (Pango/Cairo for WeasyPrint), a Python venv and deps.
# Usage:  powershell -ExecutionPolicy Bypass -File setup-windows.ps1
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "== Tlacuilo Windows setup ==" -ForegroundColor Red

# 1. GTK runtime: WeasyPrint needs Pango >= 1.44. MSYS2 ships the current one.
$GtkBin = "C:\msys64\mingw64\bin"
if (-not (Test-Path "$GtkBin\libpango-1.0-0.dll")) {
    Write-Host "GTK runtime missing; installing MSYS2 and Pango..."
    winget install --id MSYS2.MSYS2 -e --accept-package-agreements --accept-source-agreements
    & "C:\msys64\usr\bin\bash.exe" -lc "pacman -S --noconfirm --needed mingw-w64-x86_64-pango mingw-w64-x86_64-cairo mingw-w64-x86_64-gdk-pixbuf2 mingw-w64-x86_64-fontconfig mingw-w64-x86_64-harfbuzz"
} else {
    Write-Host "GTK runtime found at $GtkBin"
}

# 2. Python venv + dependencies (uv preferred, python -m venv as fallback)
$Venv = Join-Path $Root ".venv"
if (-not (Test-Path "$Venv\Scripts\python.exe")) {
    if (Get-Command uv -ErrorAction SilentlyContinue) { uv venv $Venv } else { python -m venv $Venv }
}
$Py = "$Venv\Scripts\python.exe"
if (Get-Command uv -ErrorAction SilentlyContinue) {
    uv pip install --python $Py -r (Join-Path $Root "requirements-windows.txt")
} else {
    & $Py -m pip install -r (Join-Path $Root "requirements-windows.txt")
}

Write-Host ""
Write-Host "Done. Run:  tlacuilo.cmd --help" -ForegroundColor Green
Write-Host "The launcher sets TLACUILO_GTK_BIN automatically."
