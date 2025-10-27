import json
import random
import string

# Определяем структуру пользователя
user = {
    "name": "John Doe",
    "age": 30
}

# Генерируем случайное имя файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"

# Сохраняем данные в файл
with open(random_filename, 'w') as f:
    json.dump(user, f)

print(f"User data saved to file: {random_filename}")
print(f"User: {user}")