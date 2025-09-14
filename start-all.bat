@echo off
echo ========================================
echo   Запуск Price Game Simulator
echo ========================================

echo.
echo Остановка всех процессов Node.js...
taskkill /f /im node.exe >nul 2>&1

echo.
echo Запуск Backend...
start "Backend Server" cmd /k "cd backend && npm run dev"

echo Ожидание запуска backend (5 секунд)...
timeout /t 5 /nobreak >nul

echo.
echo Запуск Frontend...
start "Frontend Server" cmd /k "npm run dev"

echo.
echo Ожидание запуска frontend (5 секунд)...
timeout /t 5 /nobreak >nul

echo.
echo ========================================
echo   Все сервисы запущены!
echo ========================================
echo.
echo Backend: http://localhost:3001
echo Frontend: http://localhost:8080
echo.
echo Нажмите любую клавишу для выхода...
pause >nul
