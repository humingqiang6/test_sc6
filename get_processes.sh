#!/bin/bash

# Генерируем случайное имя файла
randomFileName="processes_$(shuf -i 1-10000 -n 1).txt"

# Получаем список процессов и сохраняем в файл со случайным именем
ps aux > "$randomFileName"

echo "Список процессов сохранен в файл: $randomFileName"