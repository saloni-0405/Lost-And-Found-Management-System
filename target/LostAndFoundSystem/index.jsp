<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lost and Found Management System</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #f6f0ff, #fff8fc);
            color: #333;
        }

        .navbar {
            background: linear-gradient(90deg, #b497d6, #c8a8e9);
            color: white;
            padding: 18px 40px;
            font-size: 24px;
            font-weight: bold;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }

        .hero {
            max-width: 1100px;
            margin: 50px auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 40px;
            padding: 20px;
        }

        .hero-text {
            flex: 1;
        }

        .hero-text h1 {
            font-size: 42px;
            margin-bottom: 15px;
            color: #6f4e8b;
        }

        .hero-text p {
            font-size: 18px;
            line-height: 1.8;
            color: #5d5663;
            margin-bottom: 25px;
        }

        .button-group a {
            display: inline-block;
            margin: 10px 10px 0 0;
            padding: 12px 22px;
            text-decoration: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s ease;
        }

        .btn-primary {
            background: #b497d6;
            color: white;
        }

        .btn-primary:hover {
            background: #9f7fc7;
        }

        .btn-secondary {
            background: white;
            color: #8a63b8;
            border: 2px solid #c8a8e9;
        }

        .btn-secondary:hover {
            background: #f3e9ff;
        }

        .hero-card {
            flex: 1;
            background: white;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 24px rgba(164, 124, 214, 0.15);
        }

        .hero-card h2 {
            margin-top: 0;
            color: #8a63b8;
            margin-bottom: 15px;
        }

        .hero-card ul {
            padding-left: 20px;
            line-height: 2;
            color: #4f4a54;
        }

        .features {
            max-width: 1100px;
            margin: 20px auto 60px;
            padding: 20px;
        }

        .features h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #6f4e8b;
            font-size: 32px;
        }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 22px;
        }

        .feature-box {
            background: white;
            padding: 24px;
            border-radius: 16px;
            box-shadow: 0 6px 18px rgba(164, 124, 214, 0.12);
            transition: transform 0.2s ease;
        }

        .feature-box:hover {
            transform: translateY(-4px);
        }

        .feature-box h3 {
            margin-top: 0;
            color: #8a63b8;
            font-size: 22px;
        }

        .feature-box p {
            color: #5a5560;
            line-height: 1.7;
            margin-bottom: 0;
        }

        .icon {
            font-size: 30px;
            margin-bottom: 12px;
            display: block;
        }

        .footer {
            text-align: center;
            padding: 20px;
            background: linear-gradient(90deg, #b497d6, #c8a8e9);
            color: white;
            margin-top: 40px;
            font-size: 15px;
        }

        @media (max-width: 900px) {
            .hero {
                flex-direction: column;
            }

            .feature-grid {
                grid-template-columns: 1fr;
            }

            .hero-text h1 {
                font-size: 32px;
            }

            .navbar {
                text-align: center;
                padding: 16px 20px;
            }
        }
    </style>
</head>
<body>

<div class="navbar">
    🔍 Lost and Found Management System
</div>

<div class="hero">
    <div class="hero-text">
        <h1>Find Lost Items Faster on Campus</h1>
        <p>
            A simple and organized platform for students and staff to report lost or found items,
            search available records, and improve the chances of returning belongings to their rightful owner.
        </p>

        <div class="button-group">
            <a class="btn-primary" href="login.jsp">👤 User Login</a>
            <a class="btn-secondary" href="register.jsp">📝 Register</a>
            <a class="btn-secondary" href="search.jsp">🔎 Search Items</a>
            <a class="btn-primary" href="admin/adminLogin.jsp">🛡️ Admin Login</a>
        </div>
    </div>

    <div class="hero-card">
        <h2>✨ What this system does</h2>
        <ul>
            <li>Report lost items with details like location, date, and category</li>
            <li>Report found items and help return them to the right person</li>
            <li>Search and filter through all available records</li>
            <li>Submit claim requests for found items</li>
            <li>Allow admin to verify and manage reports and claims</li>
        </ul>
    </div>
</div>

<div class="features">
    <h2>Main Features</h2>

    <div class="feature-grid">
        <div class="feature-box">
            <span class="icon">👥</span>
            <h3>User Module</h3>
            <p>Users can register, log in, report lost or found items, view their reports, and claim matching items.</p>
        </div>

        <div class="feature-box">
            <span class="icon">🎒</span>
            <h3>Search and Recovery</h3>
            <p>The system helps users quickly search by item name, category, type, and location to find possible matches.</p>
        </div>

        <div class="feature-box">
            <span class="icon">🛠️</span>
            <h3>Admin Management</h3>
            <p>Admin can manage claims, monitor all item records, and update item status such as open, claimed, or returned.</p>
        </div>
    </div>
</div>

<div class="footer">
    © 2026 Lost and Found Management System by SP  | College Campus Project
</div>

</body>
</html>