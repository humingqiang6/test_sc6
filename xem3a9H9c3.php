<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, sanitizes data, and processes the form
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Initialize an array to store form data
    $formData = array();
    $errors = array();

    // Process form fields (example with common fields)
    if (isset($_POST["name"])) {
        $name = sanitizeInput($_POST["name"]);
        if (empty($name)) {
            $errors[] = "Name is required";
        } else {
            $formData['name'] = $name;
        }
    }

    if (isset($_POST["email"])) {
        $email = sanitizeInput($_POST["email"]);
        if (empty($email)) {
            $errors[] = "Email is required";
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Invalid email format";
        } else {
            $formData['email'] = $email;
        }
    }

    if (isset($_POST["message"])) {
        $message = sanitizeInput($_POST["message"]);
        if (empty($message)) {
            $errors[] = "Message is required";
        } else {
            $formData['message'] = $message;
        }
    }

    // If no errors, process the form
    if (empty($errors)) {
        // Here you can add your form processing logic
        // For example, save to database, send email, etc.
        
        // Example: Save form data to a file
        $logEntry = date('Y-m-d H:i:s') . " - Form submitted:\n";
        foreach ($formData as $key => $value) {
            $logEntry .= "$key: $value\n";
        }
        $logEntry .= "------------------------\n";
        
        file_put_contents("form_submissions.log", $logEntry, FILE_APPEND | LOCK_EX);
        
        // Success response
        $response = array(
            'status' => 'success',
            'message' => 'Form submitted successfully!',
            'data' => $formData
        );
    } else {
        // Error response
        $response = array(
            'status' => 'error',
            'message' => 'There were errors in the form submission',
            'errors' => $errors
        );
    }
    
    // Return JSON response
    header('Content-Type: application/json');
    echo json_encode($response);
    exit();
} else {
    // If not a POST request, show a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Test</title>
    </head>
    <body>
        <h2>Test Form</h2>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required><br>
            </div>
            <div>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required><br>
            </div>
            <div>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message" rows="4" cols="50" required></textarea><br>
            </div>
            <div>
                <input type="submit" value="Submit">
            </div>
        </form>
    </body>
    </html>
    <?php
}
?>