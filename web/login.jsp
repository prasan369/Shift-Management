<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shift Management System - Login</title>

 
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Inter', sans-serif;

           
            background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
            background-size: 400% 400%;
            animation: auroraMove 20s ease infinite;
            color: #e0f7fa;
            overflow: hidden;
        }

        @keyframes auroraMove {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

       
        .aurora-ribbon {
            position: absolute;
            top: -150px;
            left: -50%;
            width: 200%;
            height: 300px;
            background: linear-gradient(120deg, rgba(128,0,128,0.2), rgba(75,0,130,0.2), rgba(128,0,128,0.2));
            filter: blur(100px);
            transform: rotate(-25deg);
            animation: ribbonMove 25s linear infinite;
            pointer-events: none;
        }

        @keyframes ribbonMove {
            0% { transform: translateX(-50%) rotate(-25deg); }
            50% { transform: translateX(50%) rotate(-25deg); }
            100% { transform: translateX(-50%) rotate(-25deg); }
        }

        .login-card {
            position: relative;
            z-index: 1;
            background: rgba(255, 255, 255, 0.12); 
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.25);

            padding: 40px 35px;
            width: 100%;
            max-width: 380px;
            border-radius: 18px;

            box-shadow: 0 0 25px rgba(0,0,0,0.25);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .login-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 30px 60px rgba(0,0,0,0.35);
        }

        h3 {
            color: #e0f7fa;
            margin-bottom: 25px;
            font-size: 26px;
            font-weight: 700;
            text-shadow: 0 0 12px #a020f0;
        }

        .form-label {
            color: #b3e5fc;
            font-weight: 600;
            text-align: left;
            display: block;
            margin-bottom: 5px;
        }

        .form-control {
            width: 100%;
            margin-top: 6px;
            margin-bottom: 15px;

            padding: 12px 15px;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.15);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: #e0f7fa;
            font-size: 1rem;
            outline: none;
            transition: 0.25s;
        }

        .form-control:focus {
            border-color: #9370db;
            box-shadow: 0 0 10px rgba(147,112,219,0.4);
            background: rgba(255,255,255,0.2);
        }

        .form-control::placeholder {
            color: #c0c0ff;
        }

        .btn-login {
            width: 100%;
            padding: 12px;
            border-radius: 12px;
            border: none;
            cursor: pointer;

            font-size: 1.1rem;
            font-weight: 700;

            background: linear-gradient(135deg, #9370db, #7b68ee);
            color: #fff;

            transition: all 0.25s;
        }

        .btn-login:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 25px rgba(147,112,219,0.4);
        }

        .alert {
            background: rgba(255, 80, 80, 0.25);
            color: #fff;
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 10px;
            padding: 10px;
            margin-bottom: 15px;
            font-weight: 600;
        }
    </style>
</head>

<body>

<div class="aurora-ribbon"></div>

<div class="login-card">
    <h3>Shift Management System</h3>

    <% if(request.getAttribute("error") != null) { %>
        <div class="alert">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="LoginServlet" method="post">

        <label class="form-label" for="email">Email</label>
        <input type="email" id="email" name="email" class="form-control" placeholder="Enter email" required>

        <label class="form-label" for="password">Password</label>
        <input type="password" id="password" name="password" class="form-control" placeholder="Enter password" required>

        <button type="submit" class="btn-login">Login</button>
    </form>
</div>

</body>
</html>
