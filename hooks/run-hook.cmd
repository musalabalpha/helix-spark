: << 'CMDBLOCK'
@echo off
REM Corre hooks/<nombre>.sh en Mac, Linux y Windows. Patron "polyglot" de superpowers (MIT, obra/superpowers).
REM hooks.json lo llama con ". " al inicio: ese punto es valido en sh, en Git Bash y en PowerShell; sin el, PowerShell marca error.
REM Windows sin Git: Claude Code usa PowerShell, que abre este archivo con cmd; cmd corre este bloque y llama a hooks/<nombre>.ps1.
REM Windows con Git: Claude Code corre el comando con bash, que salta al final como en Mac.
REM Codex en Windows lee "commandWindows": "cmd /c" sirve igual si Codex usa cmd o PowerShell.
REM Mac y Linux: el shell ve ":" (no hace nada) y salta al final.
REM El nombre va sin ".sh": con ".sh" en el comando, Claude Code en Windows antepone "bash" por su cuenta.
setlocal
set "S=%~dp0%~1.ps1"
if not exist "%S%" exit /b 0
powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%S%"
exit /b %ERRORLEVEL%
CMDBLOCK

# Mac, Linux y Git Bash. Con ". " al inicio, $0 es el shell y dash no pasa $1: por eso la carpeta sale del plugin y el nombre tiene respaldo.
case "$0" in *run-hook.cmd) d="$(dirname "$0")" ;; *) d="${CLAUDE_PLUGIN_ROOT}/hooks" ;; esac
exec sh "$d/${1:-aviso}.sh"
