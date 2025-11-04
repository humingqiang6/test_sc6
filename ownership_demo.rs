fn main() {
    // 基本所有权示例
    println!("=== 基本所有权示例 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1移动到s2 - 这里发生了所有权转移
    let s2 = s1;  // s1的所有权转移到s2
    // println!("s1: {}", s1);  // 如果取消注释这一行，会报错！因为s1不再有效
    println!("s2: {}", s2);
    
    // 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权转移到函数内部
    // println!("s3: {}", s3);  // 如果取消注释这一行，会报错！
    
    // 值类型（Copy trait）示例
    println!("\n=== Copy trait 示例 ===");
    let x = 5;
    makes_copy(x);  // i32实现了Copy trait，所以这里会复制值而不是移动
    println!("x is still available: {}", x);  // 这里可以正常使用x
    
    // 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，函数返回所有权给s6
    println!("s4: {}, s6: {}", s4, s6);
    
    // 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，而不是所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效
    
    // 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);
    
    // 垂悬引用示例（注释掉，因为这会导致编译错误）
    // let reference_to_nothing = dangle();  // 这会导致编译错误
}

// 这个函数获取String的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // 函数结束时，some_string被丢弃
}

// 这个函数接收一个Copy类型的值
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里被丢弃，但因为i32实现了Copy，所以原始值不受影响
}

// 这个函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回所有权
}

// 这个函数获取所有权然后返回它
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权
}

// 计算字符串长度的函数，使用引用而不是获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问，不获取所有权
}  // s在这里是引用，所以不会被丢弃

// 修改字符串的函数，使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}  // 引用结束，但原始值被修改

// 这个函数会尝试返回一个悬垂引用，但会导致编译错误
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // 试图返回对局部变量的引用，编译器会报错
// }  // s在这里离开作用域并被丢弃，返回的引用将指向无效内存
