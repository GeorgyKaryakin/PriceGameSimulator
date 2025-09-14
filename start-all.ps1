# Price Game Simulator - Автоматический запуск
# PowerShell скрипт для запуска всех сервисов

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Запуск Price Game Simulator" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Функция для проверки порта
function Test-Port {
    param([int]$Port)
    try {
        $connection = New-Object System.Net.Sockets.TcpClient
        $connection.Connect("localhost", $Port)
        $connection.Close()
        return $true
    }
    catch {
        return $false
    }
}

# Остановка всех процессов Node.js
Write-Host "Остановка всех процессов Node.js..." -ForegroundColor Yellow
Get-Process -Name "node" -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2

# Запуск Backend
Write-Host "Запуск Backend сервера..." -ForegroundColor Green
$backendJob = Start-Job -ScriptBlock {
    Set-Location $using:PWD
    Set-Location backend
    npm run dev
}

# Ожидание запуска backend
Write-Host "Ожидание запуска backend..." -ForegroundColor Yellow
$timeout = 30
$elapsed = 0
while (-not (Test-Port 3001) -and $elapsed -lt $timeout) {
    Start-Sleep -Seconds 1
    $elapsed++
    Write-Host "." -NoNewline -ForegroundColor Yellow
}
Write-Host ""

if (Test-Port 3001) {
    Write-Host "✅ Backend запущен на http://localhost:3001" -ForegroundColor Green
} else {
    Write-Host "❌ Backend не запустился за $timeout секунд" -ForegroundColor Red
}

# Запуск Frontend
Write-Host "Запуск Frontend сервера..." -ForegroundColor Green
$frontendJob = Start-Job -ScriptBlock {
    Set-Location $using:PWD
    npm run dev
}

# Ожидание запуска frontend
Write-Host "Ожидание запуска frontend..." -ForegroundColor Yellow
$timeout = 30
$elapsed = 0
while (-not (Test-Port 8080) -and $elapsed -lt $timeout) {
    Start-Sleep -Seconds 1
    $elapsed++
    Write-Host "." -NoNewline -ForegroundColor Yellow
}
Write-Host ""

if (Test-Port 8080) {
    Write-Host "✅ Frontend запущен на http://localhost:8080" -ForegroundColor Green
} else {
    Write-Host "❌ Frontend не запустился за $timeout секунд" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Все сервисы запущены!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Backend:  http://localhost:3001" -ForegroundColor Blue
Write-Host "Frontend: http://localhost:8080" -ForegroundColor Blue
Write-Host ""
Write-Host "Для остановки сервисов нажмите Ctrl+C" -ForegroundColor Yellow
Write-Host ""

# Ожидание завершения
try {
    Wait-Job -Job $backendJob, $frontendJob
}
catch {
    Write-Host "Остановка сервисов..." -ForegroundColor Yellow
    Stop-Job -Job $backendJob, $frontendJob
    Remove-Job -Job $backendJob, $frontendJob
}
