@echo off
REM One-command publish for Windows — stages every change, commits, pushes to GitHub.
REM Pages auto-rebuilds within ~60 seconds.
REM
REM Usage:
REM   publish.bat                    -> commit with auto-message (timestamp)
REM   publish.bat "Your message"     -> commit with custom message

cd /d "%~dp0"

git status --porcelain > nul
for /f %%i in ('git status --porcelain ^| find /c /v ""') do set CHANGES=%%i
if "%CHANGES%"=="0" (
  echo Nothing to publish - working tree is clean.
  exit /b 0
)

set MSG=%~1
if "%MSG%"=="" set MSG=Update site %date% %time%

git add -A
git commit -m "%MSG%"
git push

echo.
echo Published. Live site rebuilds within ~60 seconds:
echo    https://matteocurl.github.io/ascendos-website/
