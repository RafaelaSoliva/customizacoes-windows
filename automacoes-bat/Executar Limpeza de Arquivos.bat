@echo off
:: Altera a codificação para UTF-8 para exibir acentos corretamente
chcp 65001 >nul

:: Força a execução como Administrador
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process -FilePath '%0' -Verb RunAs"
    exit /b
)

:: Ajusta a pasta de trabalho atual
cd /d "%~dp0"

echo ---------------------------------------
echo ^|   INICIANDO MANUTENCAO DE SISTEMA   ^|
echo ---------------------------------------
echo.

echo [1/5] Limpando a pasta PREFETCH...
del /s /f /q "%systemroot%\Prefetch\*.*" >nul 2>&1
for /d %%p in ("%systemroot%\Prefetch\*") do rmdir /s /q "%%p" >nul 2>&1

echo [2/5] Limpando a pasta TEMP do Windows...
del /s /f /q "%systemroot%\Temp\*.*" >nul 2>&1
for /d %%p in ("%systemroot%\Temp\*") do rmdir /s /q "%%p" >nul 2>&1

echo [3/5] Limpando a pasta TEMP do Usuario...
del /s /f /q "%USERPROFILE%\AppData\Local\Temp\*.*" >nul 2>&1
for /d %%p in ("%USERPROFILE%\AppData\Local\Temp\*") do rmdir /s /q "%%p" >nul 2>&1

echo [4/5] Limpando e reiniciando o Cache de DNS...
ipconfig /flushdns >nul 2>&1

echo [5/5] Remontando o DevDrive...
powershell -Command "Dismount-DiskImage -ImagePath 'C:\0. DevDrive\DevDrive.vhdx' -ErrorAction SilentlyContinue; Start-Sleep -Seconds 1; Mount-DiskImage -ImagePath 'C:\0. DevDrive\DevDrive.vhdx'" >nul 2>&1

:: Aguarda 2 segundos para dar tempo do DevDrive abrir a janela
timeout /t 2 /nobreak >nul

echo Fechando janelas abertas do Explorador de Arquivos...
powershell -Command "(New-Object -ComObject Shell.Application).Windows() | ForEach-Object { $_.Quit() }" >nul 2>&1

echo.
echo ---------------------------------------
echo ^|   PROCESSO CONCLUIDO COM SUCESSO!   ^|
echo ---------------------------------------
echo.

exit