@echo off
chcp 866 >nul
cd /d "%~dp0"
title Пайка
set "L=2"
set "Q=https://raw.githubusercontent.com/Bashka66/Paika/main"
if exist PaikaLauncher.exe goto da
where curl.exe >nul 2>nul
if errorlevel 1 goto alt
echo.
echo   Скачиваю новый лаунчер, 8 МБ...
curl.exe -f -L --retry 3 --connect-timeout 8 -# -o PaikaLauncher.neu "%Q%/PaikaLauncher.exe"
if errorlevel 1 goto weg
move /y PaikaLauncher.neu PaikaLauncher.exe >nul
if errorlevel 1 goto weg
:da
if not "%~1"=="" exit 0
start "" "%~dp0PaikaLauncher.exe"
exit
:weg
if exist PaikaLauncher.neu del PaikaLauncher.neu
:alt
if not exist spiel\Paika.exe goto nichts
if not exist spiel\Paika.pck goto nichts
if not "%~1"=="" exit 1
start "" /d "%~dp0spiel" "%~dp0spiel\Paika.exe"
exit
:nichts
echo.
echo   Лаунчер не скачался. Проверь интернет и запусти ещё раз.
echo.
pause
exit 1
