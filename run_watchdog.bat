@echo off
setlocal
set "APPDIR=%~dp0"
set "VERROOT=%USERPROFILE%\.workbuddy\binaries\node\versions"
set "NODE="

for /f "delims=" %%v in ('dir /b /ad /o-d "%VERROOT%" 2^>nul') do (
  if exist "%VERROOT%\%%v\node.exe" (
    set "NODE=%VERROOT%\%%v\node.exe"
    goto found
  )
)
:found
if not defined NODE (
  echo [watchdog-launcher] node.exe not found under %VERROOT% >&2
  exit /b 1
)
cd /d "%APPDIR%"
echo [watchdog-launcher] using %NODE%
"%NODE%" watchdog.js
exit /b %ERRORLEVEL%
