@echo off

set "VIDEO=video.mp4"
set "SUB=subs_2_insert.ass"
set "OUTPUT=out.mkv"

ffmpeg -i "%VIDEO%" -i "%SUB%" ^
-map 0:v:0 -map 0:a? -map 1:0 ^
-c:v copy -c:a copy -c:s copy ^
-disposition:s:0 default ^
-metadata:s:s:0 language=ita ^
-metadata:s:s:0 title="Sottotitoli italiani" ^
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