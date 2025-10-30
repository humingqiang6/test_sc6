import random
import string
from datetime import datetime

# Структура пользователя с полями имя и возраст (реализована как класс)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр структуры User
user = User("Alice", 30)

# Генерируем случайное имя файла
random_filename = f"user_data_{int(datetime.now().timestamp())}_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}.txt"

# Сохраняем данные пользователя в файл
with open(random_filename, 'w', encoding='utf-8') as file:
    file.write(f"Имя: {user.name}\n")
    file.write(f"Возраст: {user.age}\n")

print(f"Данные пользователя сохранены в файл: {random_filename}")