<?php
// PHP script to handle form processing
// This script processes a form with validation and sanitization

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Initialize variables
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $hasErrors = false;

    // Process name
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $hasErrors = true;
    } else {
        $name = sanitizeInput($_POST["name"]);
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $hasErrors = true;
        }
    }

    // Process email
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $hasErrors = true;
    } else {
        $email = sanitizeInput($_POST["email"]);
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $hasErrors = true;
        }
    }

    // Process message
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $hasErrors = true;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }

    // If no errors, process the form data
    if (!$hasErrors) {
        // In a real application, you would save to database or file
        // Here we just show a success message
        echo "<h2>Form Submission Successful</h2>";
        echo "<p><strong>Name:</strong> " . $name . "</p>";
        echo "<p><strong>Email:</strong> " . $email . "</p>";
        echo "<p><strong>Message:</strong> " . $message . "</p>";
        
        // Example: Save to a file with random name
        $data = "Name: $name\nEmail: $email\nMessage: $message\nDate: " . date('Y-m-d H:i:s') . "\n\n";
        
        // Generate random filename
        $random_name = bin2hex(random_bytes(16)) . '.txt';
        $filepath = $random_name;
        
        // Save data to file with random name
        file_put_contents($filepath, $data);
        
        echo "<p><strong>File saved as:</strong> " . htmlspecialchars($filepath) . "</p>";
        
        exit; // Stop execution after processing
    }
}

// If script is accessed directly or there were errors, show the form
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .error { color: red; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"], textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        textarea { height: 100px; }
        input[type="submit"] { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        input[type="submit"]:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? $name : ''; ?>">
            <span class="error"><?php echo $nameErr; ?></span>
        </div>

        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? $email : ''; ?>">
            <span class="error"><?php echo $emailErr; ?></span>
        </div>

        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo isset($_POST['message']) ? $message : ''; ?></textarea>
            <span class="error"><?php echo $messageErr; ?></span>
        </div>

        <input type="submit" value="Submit">
    </form>
</body>
</html>