<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>College Portal | Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

    <style>
        body {
            height: 100vh;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(-45deg, #0b2650, #4e73df, #a3bffa, #c3dafe);
            background-size: 400% 400%;
            animation: gradientBG 12s ease infinite;
            font-family: 'Poppins', sans-serif;
            color: #fff;
        }
        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .login-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(25px);
            border-radius: 25px;
            padding: 50px 40px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.4);
            animation: fadeIn 1.2s ease forwards;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h1 { font-weight: 700; font-size: 2.2rem; margin-bottom: 30px; text-shadow: 0 0 12px rgba(0,0,0,0.5); }

        .form-floating label { color: rgba(255,255,255,0.8); }
        .form-control { background: rgba(255,255,255,0.15); border: none; color: #fff; border-radius: 12px; padding-left: 45px; }
        .form-control:focus { background: rgba(255,255,255,0.25); box-shadow: 0 0 10px rgba(255,255,255,0.3); color: #fff; }
        .input-group-text { background: rgba(255,255,255,0.25); border: none; color: #fff; }
        .password-toggle { position: absolute; right: 15px; top: 15px; cursor: pointer; color: rgba(255,255,255,0.8); }

        .btn-role {
            width: 100%;
            margin: 8px 0;
            font-weight: 600;
            border-radius: 12px;
            padding: 12px;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }
        .btn-admin { background-color: #1d4ed8; border: none; color: #fff; }
        .btn-admin:hover { background-color: #2563eb; transform: translateY(-3px); box-shadow: 0 6px 20px rgba(29,78,216,0.6); }
        .btn-teacher { background-color: #16a34a; border: none; color: #fff; }
        .btn-teacher:hover { background-color: #22c55e; transform: translateY(-3px); box-shadow: 0 6px 20px rgba(22,163,74,0.6); }
        .btn-student { background-color: #f59e0b; border: none; color: #fff; }
        .btn-student:hover { background-color: #fbbf24; transform: translateY(-3px); box-shadow: 0 6px 20px rgba(245,158,11,0.6); }

        .login-footer { margin-top: 20px; font-size: 0.9rem; }
        .login-footer a { color: #fff; text-decoration: none; transition: 0.3s; }
        .login-footer a:hover { text-decoration: underline; color: #a3bffa; }
    </style>
</head>
<body>

<%
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
%>
<script>alert("<%= msg %>");</script>
<%
        session.removeAttribute("msg");
    }
%>

<div class="login-card text-center">
    <h1><i class="fa-solid fa-school"></i> College Portal</h1>

    <form action="LoginServlet" method="post">
        <!-- Username -->
        <div class="form-floating mb-3 position-relative">
            <input type="text" name="username" class="form-control" id="username" placeholder="Username" required>
            <label for="username"><i class="fa-solid fa-user"></i> Username</label>
        </div>

        <!-- Password -->
        <div class="form-floating mb-4 position-relative">
            <input type="password" name="password" class="form-control" id="password" placeholder="Password" required>
            <label for="password"><i class="fa-solid fa-lock"></i> Password</label>
            <i class="fa-solid fa-eye password-toggle" onclick="togglePassword()"></i>
        </div>

        <!-- Role Buttons -->
        <button type="submit" name="role" value="admin" class="btn btn-role btn-admin">
            <i class="fa-solid fa-user-shield"></i> Admin
        </button>
        <button type="submit" name="role" value="teacher" class="btn btn-role btn-teacher">
            <i class="fa-solid fa-chalkboard-user"></i> Teacher
        </button>
        <button type="submit" name="role" value="student" class="btn btn-role btn-student">
            <i class="fa-solid fa-user-graduate"></i> Student
        </button>
    </form>

    <div class="login-footer">
        <p><a href="#">Forgot Password?</a></p>
        <p>Don’t have an account? <a href="student-register.jsp">Create one</a></p>
    </div>
</div>

<script>
function togglePassword() {
    const pwd = document.getElementById('password');
    const icon = document.querySelector('.password-toggle');
    if (pwd.type === "password") {
        pwd.type = "text";
        icon.classList.replace('fa-eye', 'fa-eye-slash');
    } else {
        pwd.type = "password";
        icon.classList.replace('fa-eye-slash', 'fa-eye');
    }
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
