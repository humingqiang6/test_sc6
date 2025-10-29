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
    std::uniform_int_distribution<> dis(0, 9);
    
    std::stringstream ss;
    ss << "output_";
    
    // 生成10位随机数字作为文件名
    for(int i = 0; i < 10; ++i) {
        ss << dis(gen);
    }
    ss << extension;
    
    return ss.str();
}

// 将交换后的值保存到文件
template<typename T>
void save_to_file(const T& a, const T& b, const std::string& filename) {
    std::ofstream file(filename);
    if(file.is_open()) {
        file << "Value A: " << a << std::endl;
        file << "Value B: " << b << std::endl;
        file.close();
        std::cout << "Data saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << std::endl;
    }
}

int main() {
    // 示例1: 整数交换
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    
    swap_values(x, y);
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl;
    
    // 保存到随机命名的文件
    std::string filename1 = generate_random_filename(".txt");
    save_to_file(x, y, filename1);
    
    // 示例2: 浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap - a: " << a << ", b: " << b << std::endl;
    
    swap_values(a, b);
    std::cout << "After swap - a: " << a << ", b: " << b << std::endl;
    
    // 保存到随机命名的文件
    std::string filename2 = generate_random_filename(".txt");
    save_to_file(a, b, filename2);
    
    // 示例3: 字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    swap_values(str1, str2);
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    // 保存到随机命名的文件
    std::string filename3 = generate_random_filename(".txt");
    save_to_file(str1, str2, filename3);
    
    return 0;
}