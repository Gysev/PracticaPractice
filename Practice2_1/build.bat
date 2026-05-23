@echo off
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"

set "EXE="
for /f "delims=" %%I in ('where cmake 2^>nul') do if not defined EXE set "EXE=%%~I"
if not defined EXE if exist "C:\Program Files\CMake\bin\cmake.exe" set "EXE=C:\Program Files\CMake\bin\cmake.exe"
if not defined EXE if exist "%ProgramFiles(x86)%\CMake\bin\cmake.exe" set "EXE=%ProgramFiles(x86)%\CMake\bin\cmake.exe"

if not defined EXE (
    echo CMake не найден в PATH и в типичной папке Program Files.
    echo Установка: winget install --id Kitware.CMake -e
    echo После установки закройте это окно cmd и откройте заново — затем снова build.bat
    exit /b 1
)

echo CMake: "!EXE!"
"!EXE!" -B build -G "Visual Studio 17 2022" -A x64 || exit /b 1
"!EXE!" --build build --config Release || exit /b 1
echo.
echo Готово: %cd%\build\Release\practice_tray_app.exe
exit /b 0
