@echo off
echo Limpando arquivos temporários...
del /s /f /q %temp%\*.* > nul
del /s /f /q C:\Windows\Temp\*.* > nul

echo Limpando cache do Windows Update...
net stop wuauserv
net stop bits
rd /s /q C:\Windows\SoftwareDistribution
net start wuauserv
net start bits

echo Limpando logs do sistema...
del /f /q C:\Windows\Logs\*.* > nul
del /f /q C:\Windows\System32\LogFiles\*.* > nul

echo Limpando a lixeira...
rd /s /q %systemdrive%\$Recycle.Bin

echo Limpando Prefetch...
del /f /s /q C:\Windows\Prefetch\*.* > nul

echo Limpeza concluída.
pause

