// Структура пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    println!("Создан пользователь: {:?}", user);
    
    // Здесь могла бы быть логика сохранения в файл со случайным именем
    // как показано в файле create_user_file.py
}