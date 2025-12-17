@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo Downloading Maven 3.9.11 if not present...
if not exist "apache-maven-3.9.11" (
    powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://dlcdn.apache.org/maven/maven-3/3.9.11/binaries/apache-maven-3.9.11-bin.zip' -OutFile 'maven.zip' -UseBasicParsing; Expand-Archive -Path 'maven.zip' -DestinationPath '.' -Force; del maven.zip"
)

echo Building project...
call apache-maven-3.9.11\bin\mvn.cmd clean compile

echo Done. MongoDB JAR files are now in .m2 repository.
echo IDE errors should now be resolved.
