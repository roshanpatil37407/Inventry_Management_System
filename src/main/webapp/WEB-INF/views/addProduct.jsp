<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Product</title>
    <style>
        /* 🌈 Background & Layout */
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #74ebd5, #ACB6E5);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            animation: fadeIn 1s ease-in;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* 🧩 Form Box */
        form {
            background: #ffffff;
            width: 420px;
            padding: 30px 40px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            animation: pop 0.6s ease;
            transition: transform 0.3s ease;
        }

        form:hover {
            transform: scale(1.02);
        }

        @keyframes pop {
            from { transform: scale(0.8); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        /* ✨ Heading */
        h2 {
            text-align: center;
            color: #2b2d42;
            margin-bottom: 25px;
            font-size: 26px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* 🏷️ Labels */
        label {
            font-weight: 600;
            color: #333;
            display: block;
            margin-bottom: 5px;
        }

        /* 🎨 Inputs */
        input {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 18px;
            border-radius: 10px;
            border: 2px solid #ccc;
            transition: all 0.3s ease;
            font-size: 15px;
        }

        input:focus {
            border-color: #6a11cb;
            box-shadow: 0 0 10px rgba(106, 17, 203, 0.3);
            outline: none;
            transform: scale(1.02);
        }

        /* 🧿 Button Styling */
        .btn {
            display: inline-block;
            width: 48%;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: white;
            border: none;
            padding: 10px 0;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 600;
            font-size: 15px;
            transition: all 0.4s ease;
        }

        .btn:hover {
            background: linear-gradient(135deg, #2575fc, #6a11cb);
            box-shadow: 0 4px 12px rgba(0, 123, 255, 0.3);
            transform: translateY(-2px);
        }

        .btn:active {
            transform: scale(0.96);
        }

        /* ❌ Cancel Button */
        .btn-cancel {
            background: linear-gradient(135deg, #ff4b2b, #ff416c);
        }

        .btn-cancel:hover {
            background: linear-gradient(135deg, #ff416c, #ff4b2b);
        }

        /* 🌟 Button Container */
        .btn-container {
            display: flex;
            justify-content: space-between;
            margin-top: 10px;
        }

        /* ✅ Success Animation (Optional) */
        .success-message {
            text-align: center;
            color: green;
            font-weight: bold;
            display: none;
            animation: fadeInUp 0.6s ease;
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <form action="/admin/products/save" method="post" id="productForm">
        <h2>➕ Add New Product</h2>

        <label>Name:</label>
        <input type="text" name="name" placeholder="Enter product name" required>

        <label>Category:</label>
        <input type="text" name="category" placeholder="Enter category" required>

        <label>Quantity:</label>
        <input type="number" name="quantity" placeholder="Enter quantity" required>

        <label>Price (₹):</label>
        <input type="number" step="0.01" name="price" placeholder="Enter price" required>

        <div class="btn-container">
            <button type="submit" class="btn">Add Product</button>
            <a href="/admin/products"><button type="button" class="btn btn-cancel">Cancel</button></a>
        </div>

        <p class="success-message" id="successMsg">✅ Product Added Successfully!</p>
    </form>

    <script>
        // 💫 Simple success animation after form submit
        const form = document.getElementById("productForm");
        const successMsg = document.getElementById("successMsg");

        form.addEventListener("submit", function(event) {
            event.preventDefault(); // prevent actual submit for demo
            successMsg.style.display = "block";

            // subtle animation for success message
            successMsg.animate([{opacity: 0}, {opacity: 1}], {duration: 600, fill: 'forwards'});

            // optional: reset form after 2 sec
            setTimeout(() => {
                form.reset();
                successMsg.style.display = "none";
            }, 2000);
        });
    </script>

</body>
</html>
