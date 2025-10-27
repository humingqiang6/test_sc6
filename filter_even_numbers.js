// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 8; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// Function to save filtered even numbers to a randomly named file
function filterAndSaveEvenNumbers(inputArray, fileExtension = '.json') {
    // Filter even numbers
    const evenNumbers = filterEvenNumbers(inputArray);
    
    // Generate random filename
    const randomFilename = generateRandomFilename(fileExtension);
    
    // Convert to JSON string for saving
    const dataToSave = JSON.stringify(evenNumbers, null, 2);
    
    // Write to file using Node.js fs module
    const fs = require('fs');
    fs.writeFileSync(randomFilename, dataToSave);
    
    console.log(`Filtered even numbers saved to: ${randomFilename}`);
    console.log('Even numbers:', evenNumbers);
    
    return randomFilename;
}

// Example usage:
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFileName = filterAndSaveEvenNumbers(sampleArray);

module.exports = {
    filterEvenNumbers,
    filterAndSaveEvenNumbers,
    generateRandomFilename
};