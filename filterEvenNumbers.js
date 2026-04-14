const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数，并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @returns {string} - 保存文件的完整路径
 */
function filterEvenNumbersToFile(array) {
    // 过滤出偶数
    const evenNumbers = array.filter(num => num % 2 === 0);
    
    // 生成随机文件名
    const randomName = `even_numbers_${Date.now()}_${Math.random().toString(36).substring(2, 8)}.json`;
    const filePath = path.join(__dirname, randomName);
    
    // 将结果写入文件
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2), 'utf8');
    
    console.log(`偶数已过滤并保存到: ${filePath}`);
    console.log(`过滤结果: ${JSON.stringify(evenNumbers)}`);
    
    return filePath;
}

// 示例使用
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const savedFilePath = filterEvenNumbersToFile(testArray);

module.exports = { filterEvenNumbersToFile };
