<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Contact Us - A&S Parking Services</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
   background-image: url("/assets/img/download.jpg");
            background-size: cover;
            color: white;
        }

        header {
            background: linear-gradient(to right, #800000, #a52a2a);
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
            box-shadow: 0 4px 8px rgba(0,0,0,0.3);
        }

        header h1 {
            margin: 0;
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

        .container {
            max-width: 800px;
            margin: 100px auto;
            padding: 40px;
            background: rgba(0, 0, 0, 0.65);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        h2 {
            text-align: center;
            font-size: 36px;
            margin-bottom: 30px;
            color: #ffd700;
        }

        .contact-item {
            font-size: 18px;
            margin: 20px 0;
            color: #f0f0f0;
        }

        .contact-item strong {
            color: #fff;
        }

        .icon {
            margin-right: 10px;
            color: #ffd700;
        }

        footer {
            background-color: rgba(51, 51, 51, 0.85);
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
        <a href="/index">Home</a>
        <a href="/about">About Us</a>
        <a href="/services">Services</a>
        <a href="/contact">Contact Us</a>
        <a href="/">Login</a>
        <a href="/logout">Logout</a>
    </nav>
</header>

<div class="container">
    <h2>Contact Us</h2>

    <div class="contact-item">
        <span class="icon">📧</span><strong>Email:</strong> souviksingharoy1211@gmail.com
    </div>

    <div class="contact-item">
        <span class="icon">📞</span><strong>Phone:</strong> +91 7008347013
    </div>

    <div class="contact-item">
        <span class="icon">📸</span><strong>Instagram:</strong> <a style="color: #1e90ff;" href="https://www.instagram.com/souvik_singha_roy" target="_blank">@souvik_singha_roy</a>
    </div>
</div>

<footer>
    &copy; 2025 A&S Parking Services. All rights reserved.
</footer>

</body>
</html>
