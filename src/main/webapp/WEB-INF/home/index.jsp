<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Smart Parking System - Home</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-image: url("/assets/img/download3.jpg");
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed; /* fixed background */
            background-position: center;
            height: 100vh;
            color: white;
            text-align: center;
        }

        header {
            background: linear-gradient(90deg, #b30000cc, #ff4d4dcc);
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
            text-shadow: 1px 1px 2px rgba(0,0,0,0.4);
        }

        header h1 {
            margin: 0;
            font-size: 28px;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-weight: 500;
            transition: color 0.3s;
        }

        nav a:hover {
            color: #ffd700;
        }

        .main-content {
            padding: 120px 20px;
        }

        .main-content h2 {
            font-size: 42px;
            margin-bottom: 10px;
            color: #00ffff;
            text-shadow: 3px 3px 8px #000;
        }

        .main-content p {
            font-size: 22px;
            color: #ffff33;
            max-width: 700px;
            margin: 0 auto;
            text-shadow: 2px 2px 6px #000000;
        }

        footer {
            background-color: rgba(51, 51, 51, 0.9);
            color: white;
            text-align: center;
            padding: 15px;
            position: fixed;
            width: 100%;
            bottom: 0;
        }
    </style>
</head>
<body>

<header>
    <h1>A&S Parking Services</h1>
    <nav>
        <a href="/about">About Us</a>
        <a href="/services">Services</a>
        <a href="/contact">Contact Us</a>
        <a href="/">Login</a>
    </nav>
</header>

<div class="main-content">
    <h2>Welcome to A&S Parking Services!</h2>
    <p>Your ultimate solution to manage parking slots in real-time. Safe, simple, and smart!</p>
</div>

<footer>
    &copy; 2025 A&S Parking Services. All rights reserved.
</footer>

</body>
</html>
