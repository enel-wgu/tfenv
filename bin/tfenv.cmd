@echo off
setlocal

set "BASH_EXE="

if defined TFENV_BASH if exist "%TFENV_BASH%" set "BASH_EXE=%TFENV_BASH%"
if not defined BASH_EXE if exist "%ProgramFiles%\Git\bin\bash.exe" set "BASH_EXE=%ProgramFiles%\Git\bin\bash.exe"
if not defined BASH_EXE if exist "%ProgramFiles(x86)%\Git\bin\bash.exe" set "BASH_EXE=%ProgramFiles(x86)%\Git\bin\bash.exe"

if not defined BASH_EXE (
  echo tfenv: Git Bash was not found. Install Git for Windows or set TFENV_BASH to the path of bash.exe.
  exit /b 1
)

set "TFENV_SCRIPT=%~dp0tfenv"
set "TFENV_SCRIPT=%TFENV_SCRIPT:\=/%"

"%BASH_EXE%" -lc "\"%TFENV_SCRIPT%\" %*"
exit /b %ERRORLEVEL%
