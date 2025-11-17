import os
import random
import string
from pathlib import Path

def generate_random_filename(extension='php'):
    """Generate a random filename with the specified extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.{extension}"

def create_php_form_handler():
    """Create a PHP script to handle form processing and save it with a random filename."""
    
    php_code = '''<?php
/**
 * PHP script to handle form processing
 * This script processes form submissions and saves data
 */

// Function to generate a random filename
function generateRandomFileName($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Process form data
    $formData = [];
    
    // Sanitize and collect form data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars(strip_tags(trim($value)));
    }
    
    // Example: Save form data to a file or database
    $timestamp = date('Y-m-d H:i:s');
    $logEntry = "Form submission at {$timestamp}: " . json_encode($formData) . "\\n";
    
    // Save to log file
    file_put_contents('form_submissions.log', $logEntry, FILE_APPEND | LOCK_EX);
    
    // Generate a random filename and save this script with that name
    $randomFileName = generateRandomFileName('php');
    $scriptContent = file_get_contents(__FILE__);
    file_put_contents($randomFileName, $scriptContent);
    
    // Response to user
    echo "<h2>Form submitted successfully!</h2>";
    echo "<p>Form data processed and saved.</p>";
    echo "<p>This script has been saved with a random filename: <strong>{$randomFileName}</strong></p>";
    echo "<p>Submitted data: </p><pre>" . print_r($formData, true) . "</pre>";
} else {
    // Display a simple form for testing
    echo '<!DOCTYPE html>
    <html>
    <head>
        <title>Form Handler</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>';
}
?>
'''

    # Generate a random filename
    random_filename = generate_random_filename('php')
    
    # Write the PHP code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(php_code)
    
    print(f"PHP form handler script created with random filename: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_php_form_handler()