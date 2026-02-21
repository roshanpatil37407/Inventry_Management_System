<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>
    <style>
        * {
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            margin: 0;
            height: 100vh;
            background: linear-gradient(to right, rgba(0,0,0,0.4), rgba(0,0,0,0.4)),
                        url('https://images.unsplash.com/photo-1532618793079-1b4db7d3c1f0?auto=format&fit=crop&w=1350&q=80') no-repeat center center/cover;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #fff;
            text-align: center;
        }

        .welcome-box {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 40px 50px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            animation: fadeIn 1.2s ease-in-out;
        }

        h2 {
            font-size: 28px;
            margin-bottom: 10px;
            color: #fff;
            text-shadow: 0 0 8px rgba(255,255,255,0.6);
        }

        p {
            color: #f0f0f0;
            font-size: 16px;
            margin-bottom: 25px;
        }

        h3 {
            margin-bottom: 15px;
            font-weight: 500;
            color: #ffd369;
        }

        button {
            width: 180px;
            padding: 12px;
            margin: 10px;
            border: none;
            border-radius: 25px;
            background: linear-gradient(90deg, #00c6ff, #0072ff);
            color: white;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,114,255,0.4);
        }

        button:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 18px rgba(0,114,255,0.6);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <div class="welcome-box">
        <h2>Welcome, ${user.fullName}! 🎉</h2>
        <p>Your registration was <strong>successful</strong>.</p>

        <h3>Login Options:</h3>
        <form action="/loginUser" method="get" style="display:inline;">
            <button type="submit">User Login</button>
        </form>
        <form action="/loginAdmin" method="get" style="display:inline;">
            <button type="submit">Admin Login</button>
        </form>
    </div>

</body>
</html>
