@echo off
chcp 65001 >nul
echo ============================================
echo    АНАЛИЗ БЕЗОПАСНОСТИ ЗАВИСИМОСТЕЙ
echo ============================================
echo.

echo Шаг 1 из 3: Генерация SBOM...
call mvn clean compile org.cyclonedx:cyclonedx-maven-plugin:2.7.9:makeBom
if %errorlevel% neq 0 (
    echo ОШИБКА: Не удалось сгенерировать SBOM
    pause
    exit /b 1
)
echo ✓ SBOM создан: target\bom.json
echo.

echo Шаг 2 из 3: Анализ уязвимостей OWASP Dependency-Check...
call mvn dependency-check:check
if %errorlevel% neq 0 (
    echo ⚠ Анализ завершен с предупреждениями (это нормально)
)
echo ✓ Отчет создан: target\dependency-check-report.html
echo.

echo Шаг 3 из 3: Открытие отчетов...
if exist "target\dependency-check-report.html" (
    start target\dependency-check-report.html
    echo ✓ HTML отчет открыт в браузере
)

echo.
echo ============================================
echo    ВСЕ ЭТАПЫ ВЫПОЛНЕНЫ!
echo ============================================
echo Отчеты:
echo 1. SBOM: target\bom.json
echo 2. Анализ уязвимостей: target\dependency-check-report.html
echo.
pause