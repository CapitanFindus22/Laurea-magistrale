
@echo off

set "OUTPUT=subs_extracted.ass"
set "VIDEO=out.mkv"

ffmpeg -i "%VIDEO%" -map 0:2 -c:s copy "%OUTPUT%"

if errorlevel 1 (
    echo.
    echo ERRORE durante l'estrazione
)

echo.
pause
