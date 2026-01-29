<?php
/**
 * Database Connection Script
 * Connects to MySQL database
 */

$host = 'localhost';
$database = 'your_database_name';
$username = 'your_username';
$password = 'your_password';

// Create connection
$conn = new mysqli($host, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

echo "Connected successfully to MySQL database";

// Close connection
$conn->close();
?>
