@echo off
rem Lanzador Windows para sc lab of loc (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0sc-lab-of-loc.ps1" %*
exit /b %ERRORLEVEL%
