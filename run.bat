@echo off
cd /d "%~dp0"
echo ========================================
echo ATM System - Starting Server
echo ========================================
echo.

echo [1/3] Building project...
call apache-maven-3.9.11\bin\mvn.cmd clean compile

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Build failed!
    echo Please check the error messages above.
    pause
    exit /b 1
)

echo.
echo [2/3] Build successful!
echo.
echo [3/3] Starting server...
echo.
echo ========================================
echo Server will start on: http://localhost:8090
echo ========================================
echo.
echo Press Ctrl+C to stop the server
echo.
echo Opening browser in 3 seconds...
timeout /t 3 /nobreak >nul
start http://localhost:8090
echo.

call apache-maven-3.9.11\bin\mvn.cmd exec:java -Dexec.mainClass="com.atm.server.ATMServer"

pause

