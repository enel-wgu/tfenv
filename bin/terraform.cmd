@echo off
setlocal
call "%~dp0tfenv.cmd" exec %*
exit /b %ERRORLEVEL%
