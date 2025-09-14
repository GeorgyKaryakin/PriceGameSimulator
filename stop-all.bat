@echo off
echo ========================================
echo   Остановка Price Game Simulator
echo ========================================

echo.
echo Остановка всех процессов Node.js...
taskkill /f /im node.exe

echo.
echo Все сервисы остановлены!
echo.
pause
