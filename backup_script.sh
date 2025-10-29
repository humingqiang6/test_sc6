#!/bin/bash

# Проверяем, передан ли аргумент с именем файла
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Ошибка: файл $original_file не существует"
    exit 1
fi

# Генерируем случайное имя для резервной копии
backup_name="/workspace/backup_$(date +%s%N)_$(shuf -i 1000-9999 -n 1).bak"

# Создаем копию файла
cp "$original_file" "$backup_name"

echo "Резервная копия файла создана: $backup_name"