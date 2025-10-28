<?php
// Form processing script
// This script handles form submission, validates input, and processes the data

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Function to validate required fields
function validateRequired($field, $fieldName) {
    if (empty($field)) {
        return $fieldName . " is required.<br>";
    }
    return "";
}

// Check if form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Initialize error messages
    $errors = "";

    // Process form fields
    $name = sanitizeInput($_POST["name"] ?? "");
    $email = sanitizeInput($_POST["email"] ?? "");
    $message = sanitizeInput($_POST["message"] ?? "");

    // Validate required fields
    $errors .= validateRequired($name, "Name");
    $errors .= validateRequired($email, "Email");
    $errors .= validateRequired($message, "Message");

    // Validate email format
    if (!empty($email) && !validateEmail($email)) {
        $errors .= "Invalid email format.<br>";
    }

    // If no errors, process the data
    if (empty($errors)) {
        // Save data to file or database (example saves to file)
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $data .= "-------------------------\n";

        // Save to a file
        file_put_contents("form_submissions.txt", $data, FILE_APPEND | LOCK_EX);

        // Success message
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you, <strong>" . $name . "</strong>, for your message.</p>";
        echo "<p>We will contact you at <strong>" . $email . "</strong> soon.</p>";
    } else {
        // Display errors
        echo "<h2>Form Submission Errors:</h2>";
        echo "<div style='color: red;'>" . $errors . "</div>";
        echo "<p><a href='javascript:history.back()'>Go back and fix the errors</a></p>";
    }
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>

            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>

            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>

            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>