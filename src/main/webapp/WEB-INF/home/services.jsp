<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>A&S Parking Services - Services</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
             background-image: url("/assets/img/download5.jpg");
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
            max-width: 900px;
            margin: 100px auto;
            padding: 40px;
            background: rgba(0, 0, 0, 0.6);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        h2 {
            text-align: center;
            font-size: 36px;
            margin-bottom: 20px;
            color: #ffd700;
        }

        .service {
            margin: 30px 0;
        }

        .service h3 {
            color: #fff;
            font-size: 24px;
            margin-bottom: 10px;
        }

        .service p {
            font-size: 16px;
            line-height: 1.6;
            color: #ddd;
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
        <a href="contact">Contact Us</a>
        <a href="/">Login</a>
        <a href="/logout">Logout</a>
    </nav>
</header>

<div class="container">
    <h2>Our Services</h2>

    <div class="service">
        <h3>Smart Slot Allocation</h3>
        <p>Our intelligent algorithm ensures the most efficient allocation of parking slots, reducing time and improving space utilization.</p>
    </div>

    <div class="service">
        <h3>Real-Time Availability</h3>
        <p>Get live updates on parking availability through our web portal, helping users avoid unnecessary waiting and traffic congestion.</p>
    </div>

    <div class="service">
        <h3>User & Admin Dashboards</h3>
        <p>Separate dashboards for administrators and users with rich features like analytics, booking history, and slot management.</p>
    </div>

    <div class="service">
        <h3>Secure Payments & Booking</h3>
        <p>Seamless integration with payment gateways to enable secure online bookings and advance reservations.</p>
    </div>
</div>

<footer>
    &copy; 2025 A&S Parking Services. All rights reserved.
</footer>

</body>
</html>
