<?php
	$host = "localhost";
	$user = "root";
	$pswd = "";           // XAMPP default
	$dbnm = "sweetheartlibrary_db"; // Change if needed

	$conn = @mysqli_connect($host, $user, $pswd, $dbnm);

    if (!$conn) {
        die("Connection failed: " . mysqli_connect_error());
    }
?>