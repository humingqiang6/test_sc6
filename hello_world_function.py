import random
import string

def say_hello():
    print('Привет, мир!')

# Генерируем случайное имя файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'

# Сохраняем функцию в файл со случайным именем
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as file:
    file.write("def say_hello():\n    print('Привет, мир!')\n")

# Вызываем функцию для проверки
say_hello()