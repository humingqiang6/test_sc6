// Структура пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };
    
    println!("Создан пользователь: {:?}, возраст: {}", user, user.age);
    
    // Сохранение в файл в виде Rust-кода
    use std::fs::File;
    use std::io::Write;
    
    // Создание файла с данными пользователя
    let mut file = File::create("user_output.txt").expect("Не удалось создать файл");
    writeln!(file, "User {{ name: \"{}\", age: {} }}", user.name, user.age)
        .expect("Не удалось записать данные");
    
    println!("Данные пользователя сохранены в файл user_output.txt");
}

impl std::fmt::Display for User {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}", self.name)
    }
}