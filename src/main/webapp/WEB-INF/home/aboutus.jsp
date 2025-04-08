<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>About Us - A&S Parking Services</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
              background-image: url("/assets/img/download3.jpg");
            background-size: cover;
            color: #fff;
        }

        header {
            background: linear-gradient(90deg, #800000, #b22222);
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
            box-shadow: 0 4px 6px rgba(0,0,0,0.2);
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

        .container {
            max-width: 800px;
            margin: 100px auto;
            background: rgba(0, 0, 0, 0.6);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.6);
        }

        h2 {
            font-size: 32px;
            margin-bottom: 20px;
            color: #ffdd57;
            text-align: center;
        }

        p {
            font-size: 18px;
            line-height: 1.8;
            text-align: justify;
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
        <a href="contact">Contact</a>
        <a href="/">Login</a>
        <a href="/logout">Logout</a>
    </nav>
</header>

<div class="container">
    <h2>About Us</h2>
    <p>
        Welcome to <strong>A&S Parking Services</strong> — your trusted partner in smart parking solutions. Our mission is to revolutionize the parking experience by offering efficient, user-friendly, and real-time slot management systems.
    </p>
    <p>
        With a commitment to innovation and customer satisfaction, we aim to reduce traffic congestion, save time, and enhance safety for drivers. Whether you are an individual user or a large organization, our platform is designed to scale with your needs.
    </p>
    <p>
        At A&S Parking Services, we believe in a smarter, more sustainable future — and it starts with smarter parking.
    </p>
</div>

<footer>
    &copy; 2025 A&S Parking Services. All rights reserved.
</footer>

</body>
</html>
