# Диагностика сервисов Price Game Simulator

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Диагностика сервисов" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Проверка процессов Node.js
Write-Host "Процессы Node.js:" -ForegroundColor Yellow
$nodeProcesses = Get-Process -Name "node" -ErrorAction SilentlyContinue
if ($nodeProcesses) {
    $nodeProcesses | Select-Object Id, ProcessName, StartTime | Format-Table
} else {
    Write-Host "Процессы Node.js не найдены" -ForegroundColor Red
}

# Проверка портов
Write-Host "Проверка портов:" -ForegroundColor Yellow
$ports = @(3001, 8080)
foreach ($port in $ports) {
    $connection = Test-NetConnection -ComputerName "localhost" -Port $port -WarningAction SilentlyContinue
    if ($connection.TcpTestSucceeded) {
        Write-Host "✅ Порт $port - открыт" -ForegroundColor Green
    } else {
        Write-Host "❌ Порт $port - закрыт" -ForegroundColor Red
    }
}

# Проверка API endpoints
Write-Host "Проверка API endpoints:" -ForegroundColor Yellow
$endpoints = @(
    "http://localhost:3001/health",
    "http://localhost:3001/api/v1/products",
    "http://localhost:8080"
)

foreach ($endpoint in $endpoints) {
    try {
        $response = Invoke-WebRequest -Uri $endpoint -Method GET -TimeoutSec 5
        Write-Host "✅ $endpoint - работает (Status: $($response.StatusCode))" -ForegroundColor Green
    } catch {
        Write-Host "❌ $endpoint - недоступен" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Диагностика завершена" -ForegroundColor Cyan
