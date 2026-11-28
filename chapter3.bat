@echo off
chcp 65001 >nul

echo ==================================================
echo   МОДУЛЬ 3: СРАВНИТЕЛЬНЫЙ АНАЛИЗ CI/CD (WSM)
echo   Альтернативы: GitLab CI, Jenkins, CircleCI
echo ==================================================
echo.
echo Назначьте веса критериям (сумма должна быть 100):
set /p w1="Вес 1 (Скорость деплоя): "
set /p w2="Вес 2 (Простота настройки): "
set /p w3="Вес 3 (Стоимость владения): "
set /a total_weight=w1+w2+w3
if %total_weight% neq 100 (
    echo Ошибка: сумма весов = %total_weight%, а должна быть 100!
    pause
    exit /b
)
echo.
echo Оцените альтернативы по шкале 1-5:
echo --- GitLab CI ---
set /p g1="GitLab CI - Скорость: "
set /p g2="GitLab CI - Простота: "
set /p g3="GitLab CI - Стоимость: "
echo --- Jenkins ---
set /p j1="Jenkins - Скорость: "
set /p j2="Jenkins - Простота: "
set /p j3="Jenkins - Стоимость: "
echo --- CircleCI ---
set /p c1="CircleCI - Скорость: "
set /p c2="CircleCI - Простота: "
set /p c3="CircleCI - Стоимость: "

set /a score_g=g1*w1+g2*w2+g3*w3
set /a score_j=j1*w1+j2*w2+j3*w3
set /a score_c=c1*w1+c2*w2+c3*w3

echo.
echo ==================================================
echo   МАТРИЦА РЕШЕНИЙ
echo ==================================================
echo Критерий          ^| Вес ^| GitLab CI ^| Jenkins ^| CircleCI
echo Скорость деплоя   ^| %w1%  ^| %g1%        ^| %j1%     ^| %c1%
echo Простота настройки^| %w2%  ^| %g2%        ^| %j2%     ^| %c2%
echo Стоимость         ^| %w3%  ^| %g3%        ^| %j3%     ^| %c3%
echo ИТОГО (WSM)       ^|     ^| %score_g%   ^| %score_j%^| %score_c%
echo.

if %score_g% gtr %score_j% if %score_g% gtr %score_c% (
    echo Победитель: GitLab CI
    goto :done
)
if %score_j% gtr %score_g% if %score_j% gtr %score_c% (
    echo Победитель: Jenkins
    goto :done
)
if %score_c% gtr %score_g% if %score_c% gtr %score_j% (
    echo Победитель: CircleCI
    goto :done
)
echo Ничья! Требуется дополнительное сравнение.

:done
echo.
pause