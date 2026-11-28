@echo off
chcp 65001 >nul

:: === УКАЖИТЕ НАЗВАНИЕ ФАЙЛА ЗДЕСЬ (без .xml) ===
set "FILE=song"

:: === НАСТРОЙКА ПАПОК И ФАЙЛОВ ===
set "DIC=dic"
set "VOICE=model\Yoko.htsvoice"
set "SCORE_DIR=score"
set "OUT_DIR=out"

if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"

:: === ПОДБОР УНИКАЛЬНОГО ИМЕНИ ФАЙЛА ===
set "OUT_NAME=%FILE%"
set "COUNT=2"

:check_file
if exist "%OUT_DIR%\%OUT_NAME%.wav" (
    set "OUT_NAME=%FILE%(%COUNT%)"
    set /a COUNT+=1
    goto check_file
)

:: Вывод статуса перед запуском
echo ==========================================
echo  Input: %FILE%.xml
echo  Out:    %OUT_NAME%.wav
echo  Voice:    %VOICE%
echo  Start:    %time:~0,8%
echo.
echo  [Rendering...]
echo ==========================================

:: Запуск синтеза
Sinsy.exe -w j -x "%DIC%" -m "%VOICE%" -o "%OUT_DIR%\%OUT_NAME%.wav" "%SCORE_DIR%\%FILE%.xml"

echo.
echo [Done!] Done in %time:~0,8%
echo File save: %OUT_DIR%\%OUT_NAME%.wav
pause
