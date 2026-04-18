param(
    [string]$TomcatHome = $env:TOMCAT_HOME,
    [string]$TomcatBase = $env:CATALINA_BASE,
    [string]$WarPath = (Join-Path $PSScriptRoot "..\target\sistema-inventario-web.war"),
    [switch]$StartTomcat
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($TomcatHome)) {
    throw "Define TOMCAT_HOME o pasa -TomcatHome con la ruta de Tomcat."
}

$resolvedTomcat = (Resolve-Path $TomcatHome).Path
$resolvedBase = if ([string]::IsNullOrWhiteSpace($TomcatBase)) {
    if ($resolvedTomcat -like "*\scoop\apps\tomcat10\current") {
        Join-Path $env:USERPROFILE "scoop\persist\tomcat10"
    } else {
        $resolvedTomcat
    }
} else {
    (Resolve-Path $TomcatBase).Path
}
$resolvedWar = (Resolve-Path $WarPath).Path
$webappsPath = Join-Path $resolvedBase "webapps"
$startupScript = Join-Path $resolvedTomcat "bin\startup.bat"

if (-not (Test-Path $webappsPath)) {
    throw "No existe la carpeta webapps en $resolvedBase"
}

Copy-Item $resolvedWar (Join-Path $webappsPath "sistema-inventario-web.war") -Force
Write-Host "WAR copiado en $webappsPath"

if ($StartTomcat) {
    if (-not (Test-Path $startupScript)) {
        throw "No existe startup.bat en $startupScript"
    }

    $env:CATALINA_HOME = $resolvedTomcat
    $env:CATALINA_BASE = $resolvedBase
    & $startupScript
    Write-Host "Tomcat iniciado. Abre http://localhost:8080/sistema-inventario-web"
}
