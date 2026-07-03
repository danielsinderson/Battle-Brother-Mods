REM NOTE: This is a DEVELOPER script for Windows. Linux users should use build.sh.
REM
REM Adapted from Sato's Established Company build script. This version compiles
REM the scripts with the modkit before packaging. If you don't have the modkit,
REM you can skip compilation entirely - Battle Brothers loads raw .nut files -
REM and just zip up the scripts folder so the archive root contains scripts\.

@echo off

set modname=the_mentors_origin
set modkitdir=YOUR_MODKIT_BIN_PATH
set version=1.0.0

echo.
echo Creating temporary directory...
echo.

mkdir "%~dp0\tmp_scripts"
xcopy "%~dp0\scripts\" "%~dp0\tmp_scripts\" /i /e /y

REM %~dp0 refers to the drive letter + path of where THIS batch file lives

cd "%modkitdir%"
CALL "%modkitdir%\masscompile.bat" "%~dp0\tmp_scripts"

echo.
echo Copying files to dist\scripts
echo.

xcopy "%~dp0\tmp_scripts" "%~dp0\dist\scripts" /i /e /y /c

echo %~dp0

echo.
echo Removing temporary directory...
echo.

rmdir "%~dp0\tmp_scripts" /s /q

echo.
echo Removing uncompiled source from dist...
echo.

for /r "%~dp0\dist\scripts" %%f in (*.nut) do del /f /q "%%f"

echo.
echo Packaging mod into .zip...
echo.

REM Requires Powershell 5.0 / .NET Framework 4.x
powershell.exe -nologo -noprofile -command "& { Compress-Archive -Force -Path '%~dp0\dist\scripts' -DestinationPath '%~dp0\dist\%modname%_%version%.zip' }"

echo.
echo Cleaning up dist\scripts
echo.

rmdir "%~dp0\dist\scripts" /s /q

echo Done.

pause
