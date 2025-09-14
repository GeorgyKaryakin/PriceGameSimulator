# 🚀 Price Game Simulator - Руководство по запуску

## Автоматический запуск всех сервисов

Теперь вы можете запустить весь проект одной командой!

### 🎯 Быстрый старт

#### Вариант 1: Через npm (рекомендуется)
```bash
npm run start:all
```

#### Вариант 2: Windows Batch файл
```bash
start-all.bat
```

#### Вариант 3: PowerShell скрипт
```powershell
.\start-all.ps1
```

### 🛑 Остановка сервисов

#### Вариант 1: Windows Batch файл
```bash
stop-all.bat
```

#### Вариант 2: PowerShell скрипт
```powershell
.\stop-all.ps1
```

#### Вариант 3: Ручная остановка
```bash
# Остановить все процессы Node.js
taskkill /f /im node.exe
```

### 📋 Доступные команды

| Команда | Описание |
|---------|----------|
| `npm run dev` | Запуск только frontend |
| `npm run start:backend` | Запуск только backend |
| `npm run start:all` | Запуск backend + frontend одновременно |
| `npm run start:all:win` | Запуск через Windows batch файл |
| `npm run start:all:ps` | Запуск через PowerShell скрипт |
| `npm run stop:all` | Остановка через batch файл |
| `npm run stop:all:ps` | Остановка через PowerShell скрипт |

### 🌐 Доступные URL

После запуска сервисы будут доступны по адресам:

- **Frontend:** http://localhost:8080
- **Backend API:** http://localhost:3001
- **Health Check:** http://localhost:3001/health

### 🔧 Что происходит при запуске

1. **Остановка** всех существующих процессов Node.js
2. **Запуск Backend** сервера на порту 3001
3. **Ожидание** готовности backend (до 30 секунд)
4. **Запуск Frontend** сервера на порту 8080
5. **Проверка** доступности обоих сервисов

### ⚠️ Возможные проблемы

#### PowerShell Execution Policy
Если PowerShell блокирует выполнение скриптов:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

#### Порты заняты
Если порты 3001 или 8080 заняты:
1. Остановите все процессы: `npm run stop:all`
2. Проверьте занятые порты: `netstat -ano | findstr :3001`
3. Убейте процесс: `taskkill /f /pid <PID>`

### 🎉 Готово!

После успешного запуска откройте браузер и перейдите на http://localhost:8080

**Логин:** admin@example.com  
**Пароль:** password
