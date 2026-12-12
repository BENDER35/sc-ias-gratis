@echo off
rem Lanzador Windows para sc ias gratis (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0sc-ias-gratis.ps1" %*
exit /b %ERRORLEVEL%
