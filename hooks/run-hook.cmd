: << 'CMDBLOCK'
@echo off
REM Corre hooks/<nombre>.sh en Mac, Linux y Windows. Patron "polyglot" de superpowers (MIT, obra/superpowers).
REM Windows: cmd corre este bloque, busca bash de Git for Windows y le pasa el script.
REM Mac y Linux: el shell ve ":" (no hace nada) y salta al final.
REM El nombre va sin ".sh": con ".sh" en el comando, Claude Code en Windows antepone "bash" por su cuenta.
setlocal
set "B="
if exist "C:\Program Files\Git\bin\bash.exe" set "B=C:\Program Files\Git\bin\bash.exe"
if not defined B if exist "C:\Program Files (x86)\Git\bin\bash.exe" set "B=C:\Program Files (x86)\Git\bin\bash.exe"
if not defined B if defined LOCALAPPDATA if exist "%LOCALAPPDATA%\Programs\Git\bin\bash.exe" set "B=%LOCALAPPDATA%\Programs\Git\bin\bash.exe"
REM Sin Git for Windows: salir sin error. thw sigue funcionando; solo no recibe el aviso al arrancar.
if not defined B exit /b 0
REM Ruta con "/": aviso.sh usa dirname, que en Git Bash no parte rutas con "\".
set "P=%~dp0"
set "P=%P:\=/%"
"%B%" "%P%%~1.sh"
exit /b %ERRORLEVEL%
CMDBLOCK

# Mac y Linux
case "$0" in */*) d="${0%/*}" ;; *) d="." ;; esac
exec sh "$d/$1.sh"
