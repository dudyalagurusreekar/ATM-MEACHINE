@echo off
cd /d "%~dp0"
cls
echo.
echo ========================================
echo    ATM SYSTEM - QUICK START
echo ========================================
echo.

echo Checking prerequisites...
echo.

REM Check Java
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [X] Java is not installed or not in PATH
    echo     Please install Java 11 or higher
    pause
    exit /b 1
) else (
    echo [OK] Java is installed
)

REM Check if compiled
if exist target\classes\com\atm\server\ATMServer.class (
    echo [OK] Project is compiled
) else (
    echo [!] Project needs compilation...
    echo     Compiling now...
    call apache-maven-3.9.11\bin\mvn.cmd compile -q
    if %ERRORLEVEL% NEQ 0 (
        echo [X] Compilation failed!
        pause
        exit /b 1
    )
    echo [OK] Compilation successful
)

echo.
echo ========================================
echo Starting Server...
echo ========================================
echo.
echo IMPORTANT: Make sure MongoDB is running!
echo.
echo Server will start on: http://localhost:8090
echo.
echo Press Ctrl+C to stop the server
echo.
echo Opening browser in 5 seconds...
timeout /t 5 /nobreak >nul
start http://localhost:8090
echo.

call apache-maven-3.9.11\bin\mvn.cmd exec:java -Dexec.mainClass="com.atm.server.ATMServer"

