# lab2-comprehensive-Rakov

# 1. Титульные данные
**ФИО:** Раков Денис Александрович
**Группа:** 3525П1ИН2
**Номер работы:** Лабораторная работа №2
**Вариант:** 7 — Выбор CI/CD системы (GitLab CI, Jenkins, CircleCI)

# 2. Ссылка на репозиторий
https://github.com/RaiLKow/lab2-comprehensive-Rakov

# 3. Листинги модулей
# chapter1.bat — модуль выбора технологий
# chapter2.bat — модуль инспекции кода
# chapter3.bat — модуль сравнительного анализа
# lab_system.bat — главный файл интеграции

# 4. Скриншоты модулей
http://portal.unn.ru/bitrix/services/main/ajax.php?action=disk.api.file.download&SITE_ID=s1&humanRE=1&fileId=5749562&exact=N&fileName=image%20%2813%29.png
http://portal.unn.ru/bitrix/services/main/ajax.php?action=disk.api.file.download&SITE_ID=s1&humanRE=1&fileId=5749541&exact=N&fileName=image%20%2811%29.png
http://portal.unn.ru/bitrix/services/main/ajax.php?action=disk.api.file.download&SITE_ID=s1&humanRE=1&fileId=5749542&exact=N&fileName=image%20%2812%29.png
# 5. Скриншот главного меню
http://portal.unn.ru/bitrix/services/main/ajax.php?action=disk.api.file.download&SITE_ID=s1&humanRE=1&fileId=5749536&exact=N&fileName=image%20%289%29.png

# 7. Описание работы интегрированной системы
Диалоги:
модуль 1 — 5 вопросов: важность быстрого деплоя, наличие DevOps-инженера, бюджет, место хранения кода, потребность в кастомизации;
модуль 2 — 3 фрагмента конфигураций (gitlab-ci.yml, Jenkinsfile, config.yml CircleCI) с выбором типа дефекта (отсутствие обработки ошибок, магическое число, отсутствие кэширования);
модуль 3 — ввод трёх весов критериев (сумма = 100) и девяти оценок альтернатив по шкале 1–5.
Рекомендации: в тестовом прогоне GitLab CI набрал 53 балла против 30 у Jenkins и 45 у CircleCI — рекомендован GitLab CI. Уровень ревьюера — Middle Reviewer (2 из 3 правильных ответов, точность 66%). Победитель WSM при весах 40/30/30 — GitLab CI (440 баллов).
Итоговый отчёт: файл report.txt содержит дату/время запуска и три агрегированных значения: рекомендацию по CI/CD, уровень ревьюера и победителя сравнительного анализа.
Впечатления: основная сложность — экранирование символов ^& и ^| внутри echo, а также целочисленная арифметика set /a.

# 8. Инструкция по запуску
1. Скачайте папку с файлами.
2. Убедитесь, что все четыре .bat-файла лежат в одной папке.
3. Дважды кликните по lab_system.bat.
4. Выберите пункт 1/2/3 для запуска отдельного модуля или пункт 4 для последовательного прохождения всех трёх модулей.
5. Итоговый отчёт появится в консоли и будет сохранён в файл report.txt в той же папке.
6. Требования к системе: Windows 10/11, кодировка файлов UTF-8.
