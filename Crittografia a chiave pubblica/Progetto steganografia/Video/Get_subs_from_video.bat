
@echo off

SET "OUTPUT=subs_extracted.ass"
SET "VIDEO=out.mkv"

REM Estrai traccia subs
ffmpeg -i "%VIDEO%" -map 0:2 -c:s copy "%OUTPUT%"

if errorlevel 1 (
    echo.
    echo ERRORE durante l'estrazione
)

echo.
pause
