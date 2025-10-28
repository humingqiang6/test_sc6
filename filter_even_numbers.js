// JavaScript函数：过滤数组中的偶数
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// 函数：生成随机文件名
function generateRandomFileName(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let randomName = '';
    for (let i = 0; i < 10; i++) {
        randomName += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return randomName + extension;
}

// 函数：将过滤后的偶数保存到随机命名的文件中
function saveEvenNumbersToFile(arr, fileExtension = '.txt') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFileName = generateRandomFileName(fileExtension);
    
    // 使用Node.js的文件系统模块
    const fs = require('fs');
    
    // 将偶数数组转换为字符串并保存到文件
    const content = '偶数数组: [' + evenNumbers.join(', ') + ']';
    fs.writeFileSync(randomFileName, content);
    
    console.log(`偶数已保存到文件: ${randomFileName}`);
    return randomFileName;
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原数组:', numbers);

const evenNumbers = filterEvenNumbers(numbers);
console.log('偶数:', evenNumbers);

// 保存到随机命名的文件
const fileName = saveEvenNumbersToFile(numbers);
console.log('文件名:', fileName);