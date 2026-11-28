@echo off
chcp 65001 >nul

set correct=0
set total=3

echo ==================================================
echo   МОДУЛЬ 2: ИНСПЕКЦИЯ CI/CD КОНФИГУРАЦИЙ
echo ==================================================
echo.

echo --- Фрагмент 1 (GitLab CI, .gitlab-ci.yml) ---
echo stages:
echo   - build
echo   - deploy
echo.
echo build_job:
echo   stage: build
echo   script:
echo     - pip install -r requirements.txt
echo     - python -m pytest
echo.
echo deploy_job:
echo   stage: deploy
echo   script:
echo     - ssh user@server "cd app ^&^& git pull"
echo.
echo Какой дефект здесь скрыт?
echo 1. Отсутствие обработки ошибок при деплое
echo 2. Мёртвое присваивание
echo 3. Магическое число
choice /c 123 /n
if errorlevel==1 (
    echo Верно! Нет проверки успешности ssh/git pull - деплой может молча упасть.
    set /a correct+=1
) else (
    echo Неверно. Правильный ответ: 1 - отсутствие обработки ошибок.
)
echo.

echo --- Фрагмент 2 (Jenkinsfile) ---
echo pipeline {
echo   agent any
echo   stages {
echo     stage('Test') {
echo       steps {
echo         sh 'pytest --cov=app --cov-fail-under=80'
echo       }
echo     }
echo   }
echo }
echo.
echo Какой дефект здесь скрыт?
echo 1. Утечка ресурса
echo 2. Магическое число (80)
echo 3. Неинициализированная переменная
choice /c 123 /n
if errorlevel==2 (
    echo Верно! Порог покрытия 80 - магическое число, должен быть в переменной.
    set /a correct+=1
) else (
    echo Неверно. Правильный ответ: 2 - магическое число.
)
echo.

echo --- Фрагмент 3 (CircleCI config.yml) ---
echo version: 2.1
echo jobs:
echo   build:
echo     docker:
echo       - image: cimg/python:3.11
echo     steps:
echo       - checkout
echo       - run: pip install -r requirements.txt
echo       - run: python manage.py migrate
echo       - run: python manage.py test
echo.
echo Какой дефект здесь скрыт?
echo 1. Мёртвое присваивание
echo 2. Отсутствие кэширования зависимостей (медленный пайплайн)
echo 3. Синтаксическая ошибка
choice /c 123 /n
if errorlevel==2 (
    echo Верно! Нет cache для pip - каждая сборка ставит зависимости заново.
    set /a correct+=1
) else (
    echo Неверно. Правильный ответ: 2 - отсутствие кэширования.
)
echo.

echo ==================================================
echo   ИТОГОВЫЙ ОТЧЁТ
echo ==================================================
echo Просмотрено фрагментов: %total%
echo Правильных ответов: %correct%
set /a percentage=correct*100/total
echo Точность: %percentage%%%
if %percentage% geq 80 (
    echo Уровень: Senior Reviewer
) else if %percentage% geq 50 (
    echo Уровень: Middle Reviewer
) else (
    echo Уровень: Junior Reviewer
)
echo.
pause