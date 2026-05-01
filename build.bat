@echo off
REM ============================================================================
REM Build script for Windows (alternative to Makefile)
REM Demonstrates the build process that Makefile would automate
REM ============================================================================

setlocal enabledelayedexpansion

set "CC=gcc"
set "CFLAGS=-Wall -Wextra -O2"
set "CFLAGS_DEBUG=-Wall -Wextra -g -O0"
set "LIBS=-lm"
set "TARGET=program"
set "SOURCES=main.c utils.c math_utils.c"

if "%1"=="" goto help
if "%1"=="all" goto build_all
if "%1"=="debug" goto build_debug
if "%1"=="clean" goto clean
if "%1"=="help" goto help

:build_all
echo Building normal version...
%CC% %CFLAGS% -o %TARGET%.exe %SOURCES% %LIBS%
if errorlevel 1 (
    echo Build failed!
    exit /b 1
) else (
    echo Build complete: %TARGET%.exe
)
goto end

:build_debug
echo Building debug version...
%CC% %CFLAGS_DEBUG% -o %TARGET%_debug.exe %SOURCES% %LIBS%
if errorlevel 1 (
    echo Build failed!
    exit /b 1
) else (
    echo Debug build complete: %TARGET%_debug.exe
)
goto end

:clean
echo Cleaning build files...
del /Q *.o 2>nul
del /Q %TARGET%.exe 2>nul
del /Q %TARGET%_debug.exe 2>nul
echo Clean complete
goto end

:help
echo.
echo Makefile equivalent build script for Windows
echo ============================================================================
echo.
echo Usage: build.bat [target]
echo.
echo Targets:
echo   all      - Build the executable (default^)
echo   debug    - Build with debugging symbols
echo   clean    - Remove build files
echo   help     - Display this help message
echo.
exit /b 0

:end
endlocal
