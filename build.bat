@echo off
:: ─────────────────────────────────────────────────────────────────────────────
:: build.bat  –  One-click build script for Alive Image Animator
:: Requires: MinGW-w64 and CMake on PATH
:: ─────────────────────────────────────────────────────────────────────────────

echo.
echo  ================================================
echo   Alive Image Animator - Build Script
echo  ================================================
echo.

:: Check CMake
cmake --version >nul 2>&1
if errorlevel 1 (
    echo  ERROR: CMake not found on PATH.
    echo  Download from: https://cmake.org/download/
    echo  Make sure to tick "Add to PATH" during install.
    pause
    exit /b 1
)

:: Check MinGW
g++ --version >nul 2>&1
if errorlevel 1 (
    echo  ERROR: MinGW g++ not found on PATH.
    echo  Download from: https://github.com/niXman/mingw-builds-binaries/releases
    echo  See README_MINGW.md for instructions.
    pause
    exit /b 1
)

:: Create build folder
if not exist "build" mkdir build
cd build

:: Configure
echo  Configuring with CMake...
cmake .. -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Release
if errorlevel 1 (
    echo.
    echo  ERROR: CMake configuration failed.
    pause
    exit /b 1
)

:: Build
echo.
echo  Building...
cmake --build . --config Release
if errorlevel 1 (
    echo.
    echo  ERROR: Build failed. Check errors above.
    pause
    exit /b 1
)

cd ..

:: Copy exe to root for convenience
if exist "build\AliveImageAnimator.exe" (
    copy "build\AliveImageAnimator.exe" "AliveImageAnimator.exe" >nul
    echo.
    echo  ================================================
    echo   SUCCESS! AliveImageAnimator.exe is ready.
    echo   Double-click it to run the app.
    echo  ================================================
) else (
    echo  Build output not found - check for errors above.
)

echo.
pause
