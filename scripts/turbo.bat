@echo off
for /f "delims=" %%A in ('echo prompt $E^| cmd') do set "ESC=%%A"

echo %ESC%[33m[1/8] Deleting temporary files %ESC%[0m
powershell -NoProfile -ExecutionPolicy Bypass -Command "Remove-Item 'C:\Windows\Temp\*','C:\Users\*\AppData\Local\Temp\*' -Recurse -Force -ErrorAction SilentlyContinue"
echo %ESC%[32m Temporary files on all users accounts has been cleaned %ESC%[0m
echo.

echo %ESC%[33m[2/8] Disabling XBOX services %ESC%[0m
echo.
sc config XblAuthManager start= disabled
echo %ESC%[32m Service "Xbox Live Auth Manager" has been disabled %ESC%[0m
sc config wisvc start= disabled
echo %ESC%[32m Service "Windows Insider Service" has been disabled %ESC%[0m
sc config XboxNetApiSvc start= disabled
echo %ESC%[32m Service "Xbox Live Networking Service" has been disabled %ESC%[0m
sc config XboxGipSvc start= disabled
echo %ESC%[32m Service "Xbox Accessory Management Service" has been disabled %ESC%[0m
sc config XblGameSave start= disabled
echo %ESC%[32m Service "Xbox Live Game Save" has been disabled %ESC%[0m
sc config DiagTrack start= disabled
echo %ESC%[32m Service "Connected User Experiences and Telemetry" has been disabled %ESC%[0m
echo.
echo %ESC%[32m XBOX services has been disabled %ESC%[0m
echo.

echo %ESC%[33m[3/8] Disabling Windows Telemetry %ESC%[0m
echo.
powershell -Command "Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' -TaskName 'Microsoft Compatibility Appraiser Exp'; Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' -TaskName 'Microsoft Compatibility Appraiser Exp'"
echo %ESC%[32m Windows Telemtry has been disabled %ESC%[0m
echo.

echo %ESC%[33m[4/8] Checking system image %ESC%[0m
echo.
dism /online /cleanup-image /restorehealth
echo %ESC%[32m System image has been checked %ESC%[0m
echo.

echo %ESC%[33m[5/8] Checking system files integrity %ESC%[0m
echo.
sfc /scannow
echo.
echo %ESC%[32m System files integrity has been checked %ESC%[0m
echo.

echo %ESC%[33m[6/8] Refreshing DNS %ESC%[0m
echo.
ipconfig /flushdns
ipconfig /renew
echo.
echo %ESC%[32m DNS has been refreshed %ESC%[0m
echo.

echo %ESC%[33m[7/8] Updating group policies %ESC%[0m
echo.
gpupdate /force
echo.
echo %ESC%[32m Group policies has been disabled %ESC%[0m
echo.

echo %ESC%[33m[8/8] Disabling hibernation %ESC%[0m
echo.
powercfg -h off
echo.
echo %ESC%[32m Hibernation has been disabled %ESC%[0m
echo.



echo %ESC%[33m Do you want to reboot your system now? %ESC%[0m
echo %ESC%[32m [y] Yes %ESC%[0m
echo %ESC%[31m [n] No %ESC%[0m

choice /c tn /m "Reboot now?" & if errorlevel 2 goto :CANCEL & shutdown /r /t 0

:CANCEL
echo %ESC%[33mSystem reboot has been canceled%ESC%[0m
``

pause
