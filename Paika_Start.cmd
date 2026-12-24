@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
title Paika
set "L=1"
set "Q=https://raw.githubusercontent.com/Bashka66/Paika/main"
set "H_spiel="
set "H_programm="
set "N_spiel="
set "N_programm="
set "N_launcher="
echo.
echo   P A I K A
echo.
if not exist spiel mkdir spiel
if exist spiel\version.txt for /f "usebackq tokens=1,2 delims==" %%a in ("spiel\version.txt") do set "H_%%a=%%b"
if not exist spiel\Paika.pck set "H_spiel="
if not exist spiel\Paika.exe set "H_programm="
where curl.exe >nul 2>nul
if errorlevel 1 goto kein_curl
echo   Suche nach einer neuen Version ...
curl.exe -f -s -L --connect-timeout 8 --max-time 25 -o spiel\version.neu "%Q%/version.txt"
if errorlevel 1 goto kein_netz
for /f "usebackq tokens=1,2 delims==" %%a in ("spiel\version.neu") do set "N_%%a=%%b"
if "%N_spiel%"=="" goto kein_netz
if "%N_programm%"=="" goto kein_netz
if "%H_spiel%"=="%N_spiel%" if "%H_programm%"=="%N_programm%" goto aktuell
echo   Version %N_spiel% wird geladen. Fenster bitte offen lassen.
echo.
if exist spiel\neu rmdir /s /q spiel\neu
mkdir spiel\neu
if "%H_programm%"=="%N_programm%" goto daten
echo   Programm:
curl.exe -f -L --retry 5 -# -o spiel\neu\programm.zip "%Q%/programm.zip"
if errorlevel 1 goto fehler
tar.exe -xf spiel\neu\programm.zip -C spiel\neu
if errorlevel 1 goto fehler
del spiel\neu\programm.zip
:daten
if "%H_spiel%"=="%N_spiel%" goto einbauen
echo   Spiel:
curl.exe -f -L --retry 5 -# -o spiel\neu\daten.zip "%Q%/daten.zip"
if errorlevel 1 goto fehler
tar.exe -xf spiel\neu\daten.zip -C spiel\neu
if errorlevel 1 goto fehler
del spiel\neu\daten.zip
:einbauen
move /y spiel\neu\* spiel >nul
if errorlevel 1 goto belegt
rmdir /s /q spiel\neu
move /y spiel\version.neu spiel\version.txt >nul
echo.
echo   Fertig. Du hast jetzt Version %N_spiel%.
goto selbst
:aktuell
echo   Alles aktuell, Version %H_spiel%.
:selbst
if exist spiel\version.neu del spiel\version.neu
if "%N_launcher%"=="" goto los
if "%N_launcher%"=="%L%" goto los
curl.exe -f -s -L --max-time 25 -o spiel\start.neu "%Q%/Paika_Start.cmd"
if errorlevel 1 goto los
if not exist spiel\Paika.exe goto nichts
start "" /d "%~dp0spiel" "%~dp0spiel\Paika.exe" & move /y spiel\start.neu "%~f0" >nul & exit
:kein_netz
echo   Kein Internet oder GitHub antwortet nicht. Starte, was da ist.
goto los
:kein_curl
echo   Fuer Updates braucht man Windows 10 oder neuer. Starte, was da ist.
goto los
:belegt
echo.
echo   Das Spiel laeuft noch. Mach es zu und starte dann nochmal.
pause
exit /b
:fehler
echo.
echo   Das Laden hat nicht geklappt. Deine alte Version bleibt, wie sie ist.
if exist spiel\neu rmdir /s /q spiel\neu
:los
if exist spiel\version.neu del spiel\version.neu
if not exist spiel\Paika.exe goto nichts
if not exist spiel\Paika.pck goto nichts
start "" /d "%~dp0spiel" "%~dp0spiel\Paika.exe"
exit /b
:nichts
echo.
echo   Das Spiel ist noch nicht da. Pruef das Internet und starte nochmal.
pause
exit /b
