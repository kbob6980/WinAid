@ECHO OFF
TITLE WinAid - by Jakub Bobkowski
color 0A
:::
:::///////////////////////////////////////////////////////////////////////////////////
:::
::: $$\      $$\ $$\            $$$$$$\  $$\       $$\
::: $$ | $\  $$ |\__|          $$  __$$\ \__|      $$ |
::: $$ |$$$\ $$ |$$\ $$$$$$$\  $$ /  $$ |$$\  $$$$$$$ |
::: $$ $$ $$\$$ |$$ |$$  __$$\ $$$$$$$$ |$$ |$$  __$$ |
::: $$$$  _$$$$ |$$ |$$ |  $$ |$$  __$$ |$$ |$$ /  $$ |
::: $$$  / \$$$ |$$ |$$ |  $$ |$$ |  $$ |$$ |$$ |  $$ |
::: $$  /   \$$ |$$ |$$ |  $$ |$$ |  $$ |$$ |\$$$$$$$ |
::: \__/     \__|\__|\__|  \__|\__|  \__|\__| \_______| by JB
:::
:::///////////////////////////////////////////////////////////////////////////////////
:::
for /f "delims=: tokens=*" %%A in ('findstr /b ::: "%~f0"') do @echo(%%A

PING 127.0.0.1 -n 3 > nul
color 0A
setlocal enabledelayedexpansion

:: ======================================================
:: RUN AS ADMIN
:: ======================================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Starting as an administrator...
    powershell -Command "Start-Process '%0' -Verb RunAs"
    exit /b
)

:: ===============================================
:: MAIN MENU
:: ===============================================
:MENU
cls
color 0B
echo =======================================================
echo                 WinAid v0.5.4
echo =======================================================
echo.
echo   [1] System Diagnostics
echo   [2] Network
echo   [3] Energy / Battery
echo   [4] Cleaning / Optimisation
echo   [5] Services / Processes
echo   [9] TURBO
echo.
echo   [0] Exit
echo.
echo =======================================================
echo.
set /p wybor="Choose an option: "

if "%wybor%"=="1" goto DIAGNOSTICS
if "%wybor%"=="2" goto NETWORK
if "%wybor%"=="3" goto ENERGY
if "%wybor%"=="4" goto CLEAN
if "%wybor%"=="5" goto SERVICES
if "%wybor%"=="9" goto TURBO
if "%wybor%"=="69" goto MATRIX

if "%wybor%"=="0" exit
goto MENU


:: ===============================================
:: SYSTEM DIAGNOSTICS
:: ===============================================
:DIAGNOSTICS
cls
color 0E
echo ===== SYSTEM DIAGNOSTICS =====
echo.
echo   [1] SFC /scannow
echo   [2] DISM /RestoreHealth
echo   [3] CHKDSK (w/o reboot)
echo   [4] Systeminfo
echo   [5] Event Log
echo   [6] RAM Diagnostics (reboot)
echo.
echo   [0] Return
echo.
set /p d="Choose an option: "

if "%d%"=="1" sfc /scannow & pause & goto DIAGNOSTICS
if "%d%"=="2" dism /online /cleanup-image /restorehealth & echo System image checked & PING 127.0.0.1 -n 3 > nul & echo Checking system files integrity & sfc/scannow & pause & goto DIAGNOSTICS
if "%d%"=="3" chkdsk C: /scan & pause & goto DIAGNOSTICS
if "%d%"=="4" systeminfo | more & pause & goto DIAGNOSTICS
if "%d%"=="5" wevtutil qe system /c:20 /rd:true /f:text /q:"*[System[(Level=1 or Level=2)]]" | more & pause & goto DIAGNOSTICS
if "%d%"=="6" mdsched & pause & goto DIAGNOSTICS

if "%d%"=="0" goto MENU
goto DIAGNOSTICS



:: ===============================================
:: NETWORK
:: ===============================================
:NETWORK
cls
color 09
echo ===== NETWORK TOOLS =====
echo.
echo   [1] Network stack reset
echo   [2] ipconfig /all
echo   [3] Ping Google - 8.8.8.8
echo   [4] Traceroute Google 8.8.8.8
echo   [5] Open ports (netstat)
echo   [6] Wireless info
echo.
echo   [0] Return
echo.
set /p s="Choose an option: "

if "%s%"=="1" (
    ipconfig /flushdns
    netsh winsock reset
    netsh int ip reset
    echo You may need to reboot your system now
    pause
    goto NETWORK
)
if "%s%"=="2" ipconfig /all | more & pause & goto NETWORK
if "%s%"=="3" ping 8.8.8.8 & pause & goto NETWORK
if "%s%"=="4" tracert 8.8.8.8 & pause & goto NETWORK
if "%s%"=="5" netstat -ano | more & pause & goto NETWORK
if "%s%"=="6" (
    netsh wlan show interfaces
    netsh wlan show profiles
    pause
    goto NETWORK
)
if "%s%"=="0" goto MENU
goto NETWORK



:: ===============================================
:: BATTERY / ENERGY
:: ===============================================
:ENERGY
cls
color 0A
echo ===== ENERGY / BATTERY =====
echo.
echo   [1] Batteryreport (output on your desktop)
echo   [2] Energyreport (output on your desktop)
echo   [3] Devices stopping hibernation
echo   [4] Disable hibernation (powercfg -h off)

echo.
echo   [0] Return
echo.
set /p e="Choose an option: "

if "%e%"=="1" powercfg /batteryreport /output "%USERPROFILE%\Desktop\battery_report.html" & pause & goto ENERGY
if "%e%"=="2" powercfg /energy /output "%USERPROFILE%\Desktop\energy_report.html" & pause & goto ENERGY
if "%e%"=="3" powercfg /requests & pause & goto ENERGY
if "%e%"=="4" powercfg -h off & pause & goto ENERGY


if "%e%"=="0" goto MENU
goto ENERGY



:: ===============================================
:: CLEANING AND OPTIMISATION
:: ===============================================
:CLEAN
cls
color 0C
echo ===== CLEANING / OPTIMISATION =====
echo.
echo   [1] Cleanup Windows Update
echo   [2] Clean temporary files and other system thrash
echo   [3] Restart Explorer.exe
echo.
echo   [0] Return
echo.
set /p c="Choose an option: "

if "%c%"=="1" dism /online /cleanup-image /startcomponentcleanup & pause & goto CLEAN
if "%c%"=="2" powershell -NoProfile -ExecutionPolicy Bypass -Command "Remove-Item 'C:\Windows\Temp\*','C:\Users\*\AppData\Local\Temp\*' -Recurse -Force -ErrorAction SilentlyContinue" & echo Temporary files cleaned & cleanmgr & echo System thrash cleaned & pause & goto CLEAN
if "%c%"=="3" taskkill /f /im explorer.exe & start explorer.exe & goto CLEAN
if "%c%"=="0" goto MENU
goto CLEAN



:: ===============================================
:: SERVICES / PROCESSES
:: ===============================================
:SERVICES
cls
color 0D
echo ===== SERVICES / PROCESSES =====
echo.
echo   [1] Printing restart (spooler)
echo   [2] Restart Windows Update
echo   [3] List processes
echo   [4] List drivers
echo   [5] List logged on users
echo   [6] Update group policies (gpupdate /force)
echo   [7] Disable Windows Telemetry
echo   [8] Disable XBOX services
echo.
echo   [0] Return
echo.
set /p u="Choose an option: "

if "%u%"=="1" net stop spooler & net start spooler & pause & goto SERVICES
if "%u%"=="2" net stop wuauserv & net stop bits & net start wuauserv & net start bits & pause & goto SERVICES
if "%u%"=="3" tasklist | more & pause & goto SERVICES
if "%u%"=="4" driverquery /v | more & pause & goto SERVICES
if "%u%"=="5" quser | more & pause & goto SERVICES
if "%u%"=="6" gpupdate /force & pause & goto SERVICES
if "%u%"=="7" powershell -Command "Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' -TaskName 'Microsoft Compatibility Appraiser Exp'; Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' -TaskName 'Microsoft Compatibility Appraiser Exp'" & pause & goto SERVICES
if "%u%"=="8" sc config XblAuthManager start= disabled & sc config wisvc start= disabled & sc config XboxNetApiSvc start= disabled & sc config XboxGipSvc start= disabled & sc config XblGameSave start= disabled & sc config DiagTrack start= disabled & echo XBOX services has been disabled & pause & goto SERVICES

if "%u%"=="0" goto MENU
goto SERVICES


:: ===============================================
:: TURBO
:: ===============================================
:TURBO
cls
color 7
echo ===== TURBO =====
PING 127.0.0.1 -n 3 > nul
echo Everything you'll (probably) need in one place!
echo.
echo   [1] Press 1 to start
echo   [2] README - what it does, step by step
echo.
echo   [0] Return
echo.
set /p u="Choose an option: "

if "%u%"=="1" call "%~dp0\scripts\WinAid_anim.bat" & call "%~dp0\scripts\turbo" & pause & goto MENU
if "%u%"=="2" echo 1. Cleaning temporary files & echo 2. Disabling XBOX services & echo 3. Disable Windows Telemetry & echo 4. Checking system image (DISM) & echo 5. Checking system files integrity (sfc/scannow) & echo 6. Refreshing DNS & echo 7. Group Policies update & echo 8. Disable hibernation & pause & goto TURBO


if "%u%"=="0" goto MENU
goto TURBO



:: ===============================================
:: EASTER EGG - MATRIX
:: ===============================================
:MATRIX
color 4
:start
echo %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random% %random%
goto start
