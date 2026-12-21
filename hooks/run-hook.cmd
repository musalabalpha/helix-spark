: << 'CMDBLOCK'
@echo off
REM Corre hooks/<nombre>.sh en Mac, Linux y Windows. Patron "polyglot" de superpowers (MIT, obra/superpowers).
REM Windows sin Git: cmd corre este bloque y le pasa hooks/<nombre>.ps1 a PowerShell, que trae todo Windows.
REM Windows con Git: Claude Code corre el comando con bash, que salta al final como en Mac.
REM Mac y Linux: el shell ve ":" (no hace nada) y salta al final.
REM El nombre va sin ".sh": con ".sh" en el comando, Claude Code en Windows antepone "bash" por su cuenta.
setlocal
set "S=%~dp0%~1.ps1"
if not exist "%S%" exit /b 0
powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%S%"
exit /b %ERRORLEVEL%
CMDBLOCK

# Mac y Linux
case "$0" in */*) d="${0%/*}" ;; *) d="." ;; esac
exec sh "$d/$1.sh"
