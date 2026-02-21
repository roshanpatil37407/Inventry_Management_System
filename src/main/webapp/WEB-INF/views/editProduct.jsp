<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Product</title>
    <style>
        /* ✨ Global Styles */
        body {
            font-family: 'Poppins', sans-serif;
            background: url('https://images.unsplash.com/photo-1581090700227-1e37b190418e?auto=format&fit=crop&w=1350&q=80') no-repeat center center/cover;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            backdrop-filter: blur(5px);
        }

        /* 🎨 Form Container */
        .edit-form {
            background: rgba(255, 255, 255, 0.15);
            border: 2px solid rgba(255, 255, 255, 0.25);
            border-radius: 15px;
            padding: 30px 40px;
            width: 420px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(12px);
            color: #fff;
            text-align: center;
            animation: slideUp 0.8s ease;
        }

        @keyframes slideUp {
            from { transform: translateY(40px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        /* 🏷️ Heading */
        h2 {
            margin-bottom: 25px;
            font-size: 26px;
            color: #00e6e6;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* 🧾 Labels and Inputs */
        label {
            display: block;
            font-weight: 500;
            margin-top: 10px;
            text-align: left;
            color: #fff;
        }

        input {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
            outline: none;
            transition: 0.3s;
        }

        input:focus {
            background: rgba(255, 255, 255, 0.3);
            box-shadow: 0 0 8px #00e6e6;
        }

        /* 🔘 Buttons */
        .btn {
            display: inline-block;
            margin: 15px 10px 0;
            padding: 10px 25px;
            font-size: 16px;
            border: none;
            border-radius: 30px;
            font-weight: 600;
            cursor: pointer;
            color: #fff;
            background: linear-gradient(135deg, #007bff, #00c6ff);
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.4);
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 123, 255, 0.6);
        }

        .btn.cancel {
            background: linear-gradient(135deg, #ff416c, #ff4b2b);
        }

        .btn.cancel:hover {
            box-shadow: 0 8px 25px rgba(255, 65, 108, 0.6);
        }

        /* ✨ Footer */
        .footer {
            margin-top: 20px;
            font-size: 13px;
            color: #eee;
        }
    </style>
</head>
<body>

    <form class="edit-form" action="/admin/products/update" method="post">
        <h2>Edit Product</h2>

        <input type="hidden" name="id" value="${product.id}">

        <label>Name</label>
        <input type="text" name="name" value="${product.name}" required>

        <label>Category</label>
        <input type="text" name="category" value="${product.category}" required>

        <label>Quantity</label>
        <input type="number" name="quantity" value="${product.quantity}" required>

        <label>Price</label>
        <input type="number" step="0.01" name="price" value="${product.price}" required>

        <div>
            <button type="submit" class="btn">💾 Update</button>
            <button type="button" class="btn cancel" onclick="window.location.href='/admin/products'">❌ Cancel</button>
        </div>

        <div class="footer">
            © 2025 Inventory Management | Designed by Roshan Patil
        </div>
    </form>

</body>
</html>
