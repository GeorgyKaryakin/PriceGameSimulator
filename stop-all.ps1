# Price Game Simulator - Остановка всех сервисов
# PowerShell скрипт для остановки всех процессов

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Остановка Price Game Simulator" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Остановка всех процессов Node.js
Write-Host "Поиск процессов Node.js..." -ForegroundColor Yellow
$nodeProcesses = Get-Process -Name "node" -ErrorAction SilentlyContinue

if ($nodeProcesses) {
    Write-Host "Найдено $($nodeProcesses.Count) процессов Node.js" -ForegroundColor Yellow
    $nodeProcesses | Stop-Process -Force
    Write-Host "✅ Все процессы Node.js остановлены" -ForegroundColor Green
} else {
    Write-Host "Процессы Node.js не найдены" -ForegroundColor Yellow
}

# Остановка всех процессов npm
Write-Host "Поиск процессов npm..." -ForegroundColor Yellow
$npmProcesses = Get-Process -Name "npm" -ErrorAction SilentlyContinue

if ($npmProcesses) {
    Write-Host "Найдено $($npmProcesses.Count) процессов npm" -ForegroundColor Yellow
    $npmProcesses | Stop-Process -Force
    Write-Host "✅ Все процессы npm остановлены" -ForegroundColor Green
} else {
    Write-Host "Процессы npm не найдены" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Все сервисы остановлены!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Read-Host "Нажмите Enter для выхода"
