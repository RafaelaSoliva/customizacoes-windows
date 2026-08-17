@echo off
:: Altera a codificação para UTF-8
chcp 65001 > nul

:: Força a execução como Administrador
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process -FilePath '%0' -Verb RunAs"
    exit /b
)

echo ----------------------------------------
echo ^|   INICIANDO ROTINA DE ATUALIZACOES   ^|
echo ----------------------------------------
echo.

echo [1/3] Verificando atualizacoes do Windows Update...
powershell -ExecutionPolicy Bypass -Command "try { Register-PackageSource -ProviderName NuGet -Force -ErrorAction SilentlyContinue } catch {}; Set-PSRepository -Name 'PSGallery' -InstallationPolicy Trusted -ErrorAction SilentlyContinue; Install-Module PSWindowsUpdate -Force -Scope CurrentUser -ErrorAction SilentlyContinue; Import-Module PSWindowsUpdate -ErrorAction SilentlyContinue; Get-WindowsUpdate -Install -AcceptAll -AutoReboot:$false"

echo [2/3] Verificando atualizacoes de pacotes via Winget...
winget upgrade --all --accept-source-agreements --accept-package-agreements
echo.

echo [3/3] Verificando atualizacoes de apps da Microsoft Store...
powershell -ExecutionPolicy Bypass -Command "$namespaceName = 'root\cimv2\mdm\dmmap'; $className = 'MDM_EnterpriseModernAppManagement_AppManagement01'; $instance = Get-CimInstance -Namespace $namespaceName -Class $className -ErrorAction SilentlyContinue; if ($instance) { Invoke-CimMethod -InputObject $instance -MethodName UpdateScanMethod }" >nul 2>&1

echo.
echo ------------------------------------------------
echo ^|   TODAS AS ATUALIZACOES FORAM PROCESSADAS!   ^|
echo ------------------------------------------------
echo.

timeout /t 10 >nul
exit