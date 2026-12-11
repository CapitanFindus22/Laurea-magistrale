
@echo off

set "VIDEO=video.mp4"
set "SUB=output.ass"
set "OUTPUT=output.mkv"

ffmpeg -i "%VIDEO%" -i "%SUB%" ^
-map 0:v -map 0:a? -map 1:s ^
-c:v copy -c:a copy -c:s ass ^
"%OUTPUT%"

if errorlevel 1 (
    echo.
    echo ERRORE durante la creazione del file
) else (
    echo.
    echo File creato correttamente: %OUTPUT%
)

echo.
pause
