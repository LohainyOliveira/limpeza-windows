@echo off
color 0A
title Limpeza do Sistema

echo ==========================================
echo      INICIANDO LIMPEZA DO SISTEMA
echo ==========================================
echo.

:: LIMPEZA TEMP
echo Limpando arquivos temporários...
for /r "%temp%" %%i in (*) do (
    echo Apagando: %%i
    del /f /q "%%i"
)
for /r "C:\Windows\Temp" %%i in (*) do (
    echo Apagando: %%i
    del /f /q "%%i"
)
echo.

:: LIMPEZA WINDOWS UPDATE
echo Limpando cache do Windows Update...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
if exist "C:\Windows\SoftwareDistribution" (
    echo Removendo pasta SoftwareDistribution...
    rd /s /q "C:\Windows\SoftwareDistribution"
)
net start wuauserv >nul 2>&1
net start bits >nul 2>&1
echo.

:: LIMPEZA LOGS
echo Limpando logs do sistema...
for /r "C:\Windows\Logs" %%i in (*) do (
    echo Apagando: %%i
    del /f /q "%%i"
)
for /r "C:\Windows\System32\LogFiles" %%i in (*) do (
    echo Apagando: %%i
    del /f /q "%%i"
)
echo.

:: LIMPEZA LIXEIRA
echo Limpando a lixeira...
if exist "%systemdrive%\$Recycle.Bin" (
    echo Removendo: %systemdrive%\$Recycle.Bin
    rd /s /q "%systemdrive%\$Recycle.Bin"
)
echo.

:: LIMPEZA PREFETCH
echo Limpando Prefetch...
for /r "C:\Windows\Prefetch" %%i in (*) do (
    echo Apagando: %%i
    del /f /q "%%i"
)
echo.

echo ==========================================
echo          LIMPEZA CONCLUÍDA!
echo ==========================================
pause
