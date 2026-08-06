# Monitor-Laravel.ps1 - Sprint 2
Write-Host "=== MONITOR DOCKER DESDE WINDOWS ===" -ForegroundColor Cyan
Write-Host "Presiona Ctrl+C para detener" -ForegroundColor Yellow
Write-Host ""

$containers = @("app", "mysql", "redis")

while ($true) {
    Clear-Host
    Write-Host "=== MONITOR DOCKER DESDE WINDOWS ===" -ForegroundColor Cyan
    Write-Host "Actualizado: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Gray
    Write-Host ""

    $allRunning = $true

    foreach ($name in $containers) {
        $container = docker ps --filter "name=$name" --format "{{.Names}} {{.Status}}" 2>$null

        if ($container) {
            Write-Host "[OK] $name - RUNNING" -ForegroundColor Green
            Write-Host "    $container" -ForegroundColor DarkGray
        } else {
            Write-Host "[X] $name - NOT RUNNING" -ForegroundColor Red
            $allRunning = $false
        }
    }

    Write-Host ""
    Write-Host "--- Estadisticas rapidas ---" -ForegroundColor Cyan

    docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" 2>$null

    Write-Host ""
    if (-not $allRunning) {
        Write-Host "Algunos contenedores no estan corriendo! Intentando reiniciar..." -ForegroundColor Yellow
        docker compose up -d 2>$null
    }

    Start-Sleep -Seconds 10
}
