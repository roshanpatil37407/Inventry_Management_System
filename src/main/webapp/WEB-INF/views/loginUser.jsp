<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Login</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, rgba(0, 123, 255, 0.8), rgba(0, 210, 255, 0.8)),
                        url('https://images.unsplash.com/photo-1605902711622-cfb43c4437b5') no-repeat center center/cover;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
            animation: fadeIn 1s ease-in-out;
        }

        .login-box {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px 35px;
            border-radius: 15px;
            width: 340px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
            text-align: center;
            animation: slideUp 0.8s ease-out;
        }

        h2 {
            color: #007BFF;
            margin-bottom: 25px;
            font-size: 26px;
        }

        input[type="email"], input[type="password"] {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            margin-bottom: 18px;
            font-size: 15px;
            transition: 0.3s;
        }

        input:focus {
            border-color: #007BFF;
            box-shadow: 0 0 5px rgba(0, 123, 255, 0.3);
        }

        .password-container {
            position: relative;
        }

        .toggle-password {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #555;
            font-size: 14px;
            user-select: none;
        }

        button {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #007BFF, #00c6ff);
            border: none;
            border-radius: 30px;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            transform: scale(1.05);
            background: linear-gradient(135deg, #0056b3, #0096c7);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }

        p {
            color: red;
            margin-top: 12px;
            font-weight: bold;
        }

        .back-home {
            display: inline-block;
            margin-top: 15px;
            color: #007BFF;
            text-decoration: none;
            transition: 0.3s;
        }

        .back-home:hover {
            color: #0056b3;
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from {opacity: 0;}
            to {opacity: 1;}
        }

        @keyframes slideUp {
            from {transform: translateY(30px); opacity: 0;}
            to {transform: translateY(0); opacity: 1;}
        }
    </style>
</head>
<body>

<div class="login-box">
    <h2>User Login</h2>
    <form action="/loginUserProcess" method="post">
        <input type="email" name="email" placeholder="Enter Email" required>

        <div class="password-container">
            <input type="password" id="password" name="password" placeholder="Enter Password" required>
            <span class="toggle-password" onclick="togglePassword()"></span>
        </div>

        <button type="submit">Login</button>
    </form>

    <p>${error}</p>
    <a href="/" class="back-home">← Back to Register</a>
</div>

<script>
    function togglePassword() {
        const passwordField = document.getElementById("password");
        const toggleBtn = document.querySelector(".toggle-password");
        if (passwordField.type === "password") {
            passwordField.type = "text";
            toggleBtn.textContent = "";
        } else {
            passwordField.type = "password";
            toggleBtn.textContent = "";
        }
    }
</script>

</body>
</html>
