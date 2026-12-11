@echo off
setlocal enabledelayedexpansion
rem PROJECT_ALPHA Demo v0.1 - reassemble the archive from release parts
rem Put this file next to all PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip.partNN files,
rem then double-click it (or run it from cmd).
rem
rem Expected result: PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip
rem SHA256 = 73C4971CC2F111A331ACD668C77CC821C108F2BF64B34F74F32EFB3B544E0005

set "BASE=PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip"
set "OUT=%BASE%"
cd /d "%~dp0"

set COUNT=0
for %%F in ("%BASE%.part*") do set /a COUNT+=1
if %COUNT%==0 (
    echo [ERROR] No "%BASE%.part*" files found in this folder.
    echo         Put this script next to the downloaded parts.
    pause
    exit /b 1
)
echo Found %COUNT% parts.

if exist "%OUT%" (
    echo Removing existing %OUT%
    del /f /q "%OUT%"
)

rem Binary-safe concatenation, in sorted part order (part01 ... part32).
type "%BASE%.part01" > "%OUT%"
for %%F in ("%BASE%.part*") do (
    if /i not "%%~nxF"=="%BASE%.part01" type "%%F" >> "%OUT%"
)

echo Joined into %OUT%
echo.
echo Expected SHA256: 73C4971CC2F111A331ACD668C77CC821C108F2BF64B34F74F32EFB3B544E0005
where certutil >nul 2>nul
if %ERRORLEVEL%==0 (
    echo Actual SHA256  :
    certutil -hashfile "%OUT%" SHA256 | findstr /r /c:"^[0-9a-f][0-9a-f]*$"
)
echo.
echo If the hashes match, unzip %OUT% and run PROJECT_ALPHA_Demo.exe
pause
