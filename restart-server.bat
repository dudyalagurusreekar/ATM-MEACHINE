@echo off
cd /d "%~dp0"
echo ========================================
echo    ATM Server - Restart
echo ========================================
echo.

echo [1] Stopping any existing server processes...
taskkill /F /IM java.exe /FI "WINDOWTITLE eq *ATMServer*" 2>nul
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8090') do (
    echo     Killing process on port 8090: %%a
    taskkill /F /PID %%a 2>nul
)
timeout /t 2 /nobreak >nul

echo.
echo [2] Checking MongoDB...
net start MongoDB >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo     MongoDB is running
) else (
    echo     [!] MongoDB might not be running
    echo     Please start MongoDB manually: net start MongoDB
)

echo.
echo [3] Compiling project...
call apache-maven-3.9.11\bin\mvn.cmd clean compile -q
if %ERRORLEVEL% NEQ 0 (
    echo     [X] Compilation failed!
    pause
    exit /b 1
)
echo     [OK] Compilation successful

echo.
echo [4] Starting server...
echo.
echo ========================================
echo Server starting on http://localhost:8090
echo ========================================
echo.
echo Opening browser in 5 seconds...
timeout /t 5 /nobreak >nul
start http://localhost:8090
echo.

call apache-maven-3.9.11\bin\mvn.cmd exec:java -Dexec.mainClass="com.atm.server.ATMServer"

