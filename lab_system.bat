@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

rem Обнуляем переменные результатов, чтобы не подхватить «мусор»
set winner=
set reviewer_level=
set wsm_winner=

:menu
cls
echo ========================================
echo   СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo   Вариант 7 - Выбор CI/CD системы
echo ========================================
echo.
echo 1. Модуль выбора технологий
echo 2. Модуль инспекции кода
echo 3. Модуль сравнительного анализа
echo 4. Запустить все модули последовательно
echo 5. Выход
echo.
set /p choice="Ваш выбор: "

if "%choice%"=="1" (
    call chapter1.bat
    goto menu
)
if "%choice%"=="2" (
    call chapter2.bat
    goto menu
)
if "%choice%"=="3" (
    call chapter3.bat
    goto menu
)
if "%choice%"=="4" goto :all
if "%choice%"=="5" goto :eof
goto menu

:all
cls
echo ========================================
echo   ПОСЛЕДОВАТЕЛЬНЫЙ ЗАПУСК ВСЕХ МОДУЛЕЙ
echo ========================================
echo.

echo >>> МОДУЛЬ 1: ВЫБОР ТЕХНОЛОГИЙ
call chapter1.bat
echo.
echo >>> МОДУЛЬ 2: ИНСПЕКЦИЯ КОДА
call chapter2.bat
echo.
echo >>> МОДУЛЬ 3: СРАВНИТЕЛЬНЫЙ АНАЛИЗ
call chapter3.bat
echo.

rem ---- Подстраховка: если модуль не установил переменную ----
if "!winner!"=="" set winner=не определена
if "!reviewer_level!"=="" set reviewer_level=не определён
if "!wsm_winner!"=="" set wsm_winner=не определён

echo ========================================
echo   ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ
echo ========================================
echo.
echo Модуль 1 - Рекомендуемая CI/CD: !winner!
echo Модуль 2 - Уровень ревьюера:    !reviewer_level!
echo Модуль 3 - Победитель WSM:      !wsm_winner!
echo.

rem ---- Запись отчёта в report.txt ----
(
echo ========================================
echo   ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ
echo   Дата: %date% %time%
echo ========================================
echo.
echo Модуль 1: Рекомендация по CI/CD   - !winner!
echo Модуль 2: Уровень ревьюера        - !reviewer_level!
echo Модуль 3: Победитель анализа WSM  - !wsm_winner!
) > report.txt

echo Отчёт сохранён в report.txt
echo.
pause
goto menu