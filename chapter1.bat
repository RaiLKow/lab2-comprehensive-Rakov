@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set score_gitlab=0
set score_jenkins=0
set score_circle=0

echo ==================================================
echo   МОДУЛЬ 1: ВЫБОР CI/CD СИСТЕМЫ
echo ==================================================
echo.

echo Вопрос 1: Насколько важен быстрый деплой (скорость пайплайна)?
echo 1. Критичен - нужен деплой за минуты
echo 2. Средний приоритет
echo 3. Не критичен
choice /c 123 /n
if errorlevel==3 set /a score_jenkins+=5
if errorlevel==2 set /a score_gitlab+=10 & set /a score_circle+=8
if errorlevel==1 set /a score_circle+=15 & set /a score_gitlab+=10
echo.

echo Вопрос 2: Есть ли у команды выделенный DevOps-инженер?
echo 1. Да, есть
echo 2. Нет, разработчики сами настраивают
choice /c 12 /n
if errorlevel==1 set /a score_jenkins+=15 & set /a score_gitlab+=8
if errorlevel==2 set /a score_gitlab+=15 & set /a score_circle+=12
echo.

echo Вопрос 3: Насколько важен бюджет (стоимость решения)?
echo 1. Минимальный бюджет - только бесплатные тарифы
echo 2. Готовы платить за удобство
echo 3. Бюджет не ограничен
choice /c 123 /n
if errorlevel==3 set /a score_circle+=10 & set /a score_gitlab+=8
if errorlevel==2 set /a score_circle+=12 & set /a score_gitlab+=8
if errorlevel==1 set /a score_jenkins+=10 & set /a score_gitlab+=12
echo.

echo Вопрос 4: Где хранится код проекта?
echo 1. Уже в GitLab
echo 2. В GitHub / Bitbucket
echo 3. Свой сервер (self-hosted)
choice /c 123 /n
if errorlevel==3 set /a score_jenkins+=15 & set /a score_gitlab+=5
if errorlevel==2 set /a score_circle+=15 & set /a score_jenkins+=5
if errorlevel==1 set /a score_gitlab+=20
echo.

echo Вопрос 5: Требуется ли сложная кастомизация пайплайнов?
echo 1. Да, очень гибкие сценарии
echo 2. Стандартных возможностей достаточно
choice /c 12 /n
if errorlevel==1 set /a score_jenkins+=15
if errorlevel==2 set /a score_gitlab+=12 & set /a score_circle+=10
echo.

echo ==================================================
echo   РЕЗУЛЬТАТЫ ОПРОСА
echo ==================================================
echo GitLab CI: %score_gitlab%
echo Jenkins:   %score_jenkins%
echo CircleCI:  %score_circle%
echo.

if %score_gitlab% geq %score_jenkins% if %score_gitlab% geq %score_circle% (
    set winner=GitLab CI
    goto :show
)
if %score_jenkins% geq %score_gitlab% if %score_jenkins% geq %score_circle% (
    set winner=Jenkins
    goto :show
)
set winner=CircleCI

:show
echo Рекомендация: %winner%
echo.
pause