@echo off
cd /d "%~dp0"
echo Starting ATM Server...
echo.
echo Make sure MongoDB is running first!
echo.
echo Server will start on: http://localhost:8090
echo Press Ctrl+C to stop the server
echo.

call apache-maven-3.9.11\bin\mvn.cmd exec:java -Dexec.mainClass="com.atm.server.ATMServer"

