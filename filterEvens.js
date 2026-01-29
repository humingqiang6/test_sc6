/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @returns {Promise<string>} - 返回保存的文件名
 */
function filterEvensAndSave(arr) {
    // 过滤出偶数
    const evens = arr.filter(num => num % 2 === 0);
    
    // 生成随机文件名
    const timestamp = Date.now();
    const randomNum = Math.floor(Math.random() * 100000);
    const filename = `evens_${timestamp}_${randomNum}.json`;
    
    // 在Node.js环境中保存文件
    const fs = require('fs');
    fs.writeFileSync(filename, JSON.stringify(evens, null, 2));
    
    return filename;
}

// 示例使用
if (typeof module !== 'undefined' && module.exports) {
    module.exports = filterEvensAndSave;
    
    // 如果直接运行此文件，显示示例
    if (require.main === module) {
        const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
        const filename = filterEvensAndSave(testArray);
        console.log(`偶数已保存到文件: ${filename}`);
    }
}
