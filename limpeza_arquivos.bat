@echo off
color 0F
title Limpeza Completa do Sistema

echo ==========================================
echo         INICIANDO LIMPEZA DO SISTEMA
echo ==========================================
echo.

:: LIMPEZA TEMP
echo [1/6] Limpando arquivos temporários...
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
echo [2/6] Limpando cache do Windows Update...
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
echo [3/6] Limpando logs do sistema...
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
echo [4/6] Limpando a lixeira...
if exist "%systemdrive%\$Recycle.Bin" (
    echo Removendo: %systemdrive%\$Recycle.Bin
    rd /s /q "%systemdrive%\$Recycle.Bin"
)
echo.

:: LIMPEZA PREFETCH
echo [5/6] Limpando Prefetch...
for /r "C:\Windows\Prefetch" %%i in (*) do (
    echo Apagando: %%i
    del /f /q "%%i"
)
echo.

:: FINALIZAÇÃO
echo [6/6] Finalizando...
echo ==========================================
echo          LIMPEZA CONCLUÍDA COM SUCESSO!
echo ==========================================
echo.
pause
