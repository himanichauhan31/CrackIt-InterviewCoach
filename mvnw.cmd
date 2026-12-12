@echo off
setlocal
set "BASE_DIR=%~dp0"
set "PROPS=%BASE_DIR%.mvn\wrapper\maven-wrapper.properties"
set "DIST_URL="
for /f "usebackq tokens=1,* delims==" %%A in (`findstr /b "distributionUrl=" "%PROPS%"`) do set "DIST_URL=%%B"
if "%DIST_URL%"=="" (
  echo distributionUrl not found in maven-wrapper.properties
  exit /b 1
)
set "URL_PATH=%DIST_URL:/=\%"
for %%F in ("%URL_PATH%") do set "ARCHIVE=%%~nF"
set "INNER=%ARCHIVE:-bin=%"
if defined MAVEN_USER_HOME (set "ROOT=%MAVEN_USER_HOME%") else (set "ROOT=%USERPROFILE%\.m2")
set "MAVEN_HOME_DIR=%ROOT%\wrapper\dists\%ARCHIVE%"
if exist "%MAVEN_HOME_DIR%\bin\mvn.cmd" goto run
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; $t=Join-Path $env:TEMP ([Guid]::NewGuid().ToString()); New-Item -ItemType Directory -Path $t | Out-Null; $z=Join-Path $t 'maven.zip'; Invoke-WebRequest -UseBasicParsing -Uri $env:DIST_URL -OutFile $z; Expand-Archive -Path $z -DestinationPath $t -Force; New-Item -ItemType Directory -Force -Path (Split-Path $env:MAVEN_HOME_DIR) | Out-Null; Move-Item -Path (Join-Path $t $env:INNER) -Destination $env:MAVEN_HOME_DIR; Remove-Item -Recurse -Force $t"
if errorlevel 1 exit /b 1
:run
call "%MAVEN_HOME_DIR%\bin\mvn.cmd" %*
exit /b %ERRORLEVEL%
