@echo off
setlocal enabledelayedexpansion
chcp 866 >nul
cd /d "%~dp0"
title Пайка
set "L=1"
set "NUR=%~1"
set "ERG=0"
set "Q=https://raw.githubusercontent.com/Bashka66/Paika/main"
set "H_spiel="
set "H_programm="
set "N_spiel="
set "N_programm="
set "N_launcher_ru="
echo.
echo   П А Й К А
echo.
if not exist spiel mkdir spiel
if exist spiel\version.txt for /f "usebackq tokens=1,2 delims==" %%a in ("spiel\version.txt") do set "H_%%a=%%b"
if not exist spiel\Paika.pck set "H_spiel="
if not exist spiel\Paika.exe set "H_programm="
where curl.exe >nul 2>nul
if errorlevel 1 goto kein_curl
echo   Проверяю, есть ли новая версия...
curl.exe -f -s -L --connect-timeout 8 --max-time 25 -o spiel\version.neu "%Q%/version.txt"
if errorlevel 1 goto kein_netz
for /f "usebackq tokens=1,2 delims==" %%a in ("spiel\version.neu") do set "N_%%a=%%b"
if "%N_spiel%"=="" goto kein_netz
if "%N_programm%"=="" goto kein_netz
if "%H_spiel%"=="%N_spiel%" if "%H_programm%"=="%N_programm%" goto aktuell
echo   Скачиваю версию %N_spiel%. Не закрывай это окно.
echo.
if exist spiel\neu rmdir /s /q spiel\neu
mkdir spiel\neu
if "%H_programm%"=="%N_programm%" goto daten
echo   Программа:
curl.exe -f -L --retry 5 -# -o spiel\neu\programm.zip "%Q%/programm.zip"
if errorlevel 1 goto fehler
tar.exe -xf spiel\neu\programm.zip -C spiel\neu
if errorlevel 1 goto fehler
del spiel\neu\programm.zip
:daten
if "%H_spiel%"=="%N_spiel%" goto einbauen
echo   Игра:
curl.exe -f -L --retry 5 -# -o spiel\neu\daten.zip "%Q%/daten.zip"
if errorlevel 1 goto fehler
tar.exe -xf spiel\neu\daten.zip -C spiel\neu
if errorlevel 1 goto fehler
del spiel\neu\daten.zip
:einbauen
if exist spiel\neu\LIESMICH.txt del spiel\neu\LIESMICH.txt
move /y spiel\neu\* spiel >nul
if errorlevel 1 goto belegt
rmdir /s /q spiel\neu
move /y spiel\version.neu spiel\version.txt >nul
echo.
echo   Готово. Установлена версия %N_spiel%.
goto selbst
:aktuell
echo   Обновлений нет, версия %H_spiel%.
:selbst
if exist spiel\version.neu del spiel\version.neu
if "%N_launcher_ru%"=="" goto los
if "%N_launcher_ru%"=="%L%" goto los
curl.exe -f -s -L --max-time 25 -o spiel\start.neu "%Q%/Paika_RU.cmd"
if errorlevel 1 goto los
if not exist spiel\Paika.exe goto nichts
if "%NUR%"=="" start "" /d "%~dp0spiel" "%~dp0spiel\Paika.exe"
move /y spiel\start.neu "%~f0" >nul & exit
:kein_netz
echo   Нет интернета, или GitHub не отвечает. Запускаю то, что есть.
set "ERG=1"
goto los
:kein_curl
echo   Для загрузки нужна Windows 10 или новее. Запускаю то, что есть.
set "ERG=1"
goto los
:belegt
echo.
echo   Игра ещё запущена. Закрой её и попробуй ещё раз.
echo.
echo   Нажми любую клавишу.
pause >nul
exit 1
:fehler
echo.
echo   Скачать не получилось. Старая версия, если она была, осталась на месте.
set "ERG=1"
if exist spiel\neu rmdir /s /q spiel\neu
:los
if exist spiel\version.neu del spiel\version.neu
if not exist spiel\Paika.exe goto nichts
if not exist spiel\Paika.pck goto nichts
if not "%NUR%"=="" exit %ERG%
start "" /d "%~dp0spiel" "%~dp0spiel\Paika.exe"
exit
:nichts
echo.
echo   Игра ещё не скачана. Проверь интернет и запусти ещё раз.
echo.
echo   Нажми любую клавишу.
pause >nul
exit 1
