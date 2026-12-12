@echo off

SET "VIDEO=video.mp4"
SET "SUB=subs_2_insert.ass"
SET "OUTPUT=out.mkv"

ffmpeg -i "%VIDEO%" -i "%SUB%" ^                rem input video(0) e subs(1)
-map 0:v:0 -map 0:a? -map 1:0 ^                 rem 1° traccia video(0) + 1° traccia audio(0, opz) + 1° traccia subs(1)
-c:v copy -c:a copy -c:s copy ^                 rem copia senza ricodifica
-disposition:s:0 default ^                      rem 1° traccia subs predefinita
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