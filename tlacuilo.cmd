@echo off
setlocal
set "ROOT=%~dp0"
if not defined TLACUILO_GTK_BIN if exist "C:\msys64\mingw64\bin\libpango-1.0-0.dll" set "TLACUILO_GTK_BIN=C:\msys64\mingw64\bin"
if exist "%ROOT%.venv\Scripts\python.exe" (set "PY=%ROOT%.venv\Scripts\python.exe") else (set "PY=python")
"%PY%" "%ROOT%tlacuilo\scripts\build.py" %*
