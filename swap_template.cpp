#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_data_" << dis(gen) << extension;
    return oss.str();
}

// 将交换前后的值保存到随机命名的文件中
template<typename T>
void swap_and_save(T& a, T& b, const std::string& variable_name_a = "a", const std::string& variable_name_b = "b") {
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 打开文件进行写入
    std::ofstream file(filename);
    
    if (!file.is_open()) {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return;
    }
    
    // 记录交换前的值
    file << "Before swap:" << std::endl;
    file << variable_name_a << " = " << a << std::endl;
    file << variable_name_b << " = " << b << std::endl;
    
    // 执行交换
    swap_values(a, b);
    
    // 记录交换后的值
    file << "\nAfter swap:" << std::endl;
    file << variable_name_a << " = " << a << std::endl;
    file << variable_name_b << " = " << b << std::endl;
    
    file.close();
    
    std::cout << "Values swapped and saved to file: " << filename << std::endl;
}

// 示例用法
int main() {
    int x = 10, y = 20;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    swap_and_save(x, y, "x", "y");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    std::cout << std::endl;
    
    double a = 3.14, b = 2.71;
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    swap_and_save(a, b, "a", "b");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    std::cout << std::endl;
    
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Original values: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swap_and_save(str1, str2, "str1", "str2");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}