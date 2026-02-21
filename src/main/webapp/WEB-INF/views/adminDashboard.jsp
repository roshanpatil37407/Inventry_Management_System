<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        /* 🌈 Global Styles */
        body {
            font-family: 'Poppins', sans-serif;
            background: url('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1400&q=80') no-repeat center center/cover;
            margin: 0;
            height: 100vh;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            backdrop-filter: blur(4px);
            animation: fadeIn 1.2s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* 🧭 Dashboard Card */
        .dashboard {
            background: rgba(0, 0, 0, 0.65);
            padding: 40px 60px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.4);
            text-align: center;
            width: 500px;
            animation: zoomIn 0.8s ease;
        }

        @keyframes zoomIn {
            from { transform: scale(0.8); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        /* 🏷️ Heading */
        h1 {
            font-size: 32px;
            margin-bottom: 10px;
            color: #00e6e6;
            text-transform: uppercase;
            letter-spacing: 1.5px;
        }

        h2 {
            color: #fff;
            font-size: 20px;
            margin-bottom: 15px;
            font-weight: 400;
        }

        p {
            font-size: 16px;
            color: #ddd;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        /* 🔘 Buttons */
        .btn {
            display: inline-block;
            margin: 10px;
            padding: 12px 25px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 30px;
            border: none;
            cursor: pointer;
            color: #fff;
            background: linear-gradient(135deg, #007bff, #00c6ff);
            transition: all 0.4s ease;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.4);
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 123, 255, 0.6);
        }

        .btn:active {
            transform: scale(0.96);
        }

        .logout {
            background: linear-gradient(135deg, #ff416c, #ff4b2b);
        }

        .logout:hover {
            box-shadow: 0 8px 25px rgba(255, 65, 108, 0.6);
        }

        /* ✨ Footer */
        footer {
            margin-top: 25px;
            font-size: 13px;
            color: #aaa;
        }

        footer a {
            color: #00c6ff;
            text-decoration: none;
        }

        footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="dashboard">
        <h1>Admin Dashboard</h1>
        <h2>${message}</h2>
        <p>
            Welcome to the <b>Inventory Management System</b> Admin Panel.  
            Here, you can <b>manage products</b>, <b>track stock levels</b>, and <b>update inventory</b> in real-time.  
            Keep your store organized and efficient with just a few clicks!
        </p>

        <div class="actions">
            <button class="btn" onclick="window.location.href='/admin/products'">📦 View Product List</button>
            <button class="btn" onclick="window.location.href='/admin/products/add'">➕ Add New Product</button>
            <button class="btn logout" onclick="window.location.href='/loginAdmin'">🚪 Logout</button>
        </div>

        <footer>
            &copy; 2025 Inventory Management System | Designed by <a href="#">Roshan Patil</a>
        </footer>
    </div>

</body>
</html>
