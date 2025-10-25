<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teacher Dashboard | College Portal</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        /* Background and layout */
        body {
            height: 100vh;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #0b2650, #1e3c72, #2a5298);
            background-size: 400% 400%;
            animation: gradientShift 12s ease infinite;
            font-family: 'Poppins', sans-serif;
            color: #fff;
        }

        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Card styling */
        .login-card {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(18px);
            border-radius: 25px;
            padding: 40px 35px;
            width: 100%;
            max-width: 480px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.4);
            color: #fff;
            text-align: center;
        }

        .login-card h2 {
            font-weight: 700;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }

        .form-control {
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: #fff;
            font-weight: 500;
        }

        .form-control::placeholder {
            color: #e0e0e0;
        }

        .btn-custom {
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(0,0,0,0.3);
        }

        .alert {
            border-radius: 12px;
            padding: 10px;
        }

        a {
            text-decoration: none;
        }

        .footer-links {
            margin-top: 20px;
            font-size: 14px;
        }

        .footer-links a {
            color: #e0e0e0;
            transition: color 0.3s;
        }

        .footer-links a:hover {
            color: #fff;
        }
    </style>
</head>

<body>
    <div class="login-card">
        <h2><i class="bi bi-person-badge"></i> Teacher Login</h2>

        <!-- Session Message -->
        <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
            <div class="alert alert-info text-dark fw-semibold"><%= msg %></div>
        <%
                session.removeAttribute("msg");
            }
        %>

        <!-- If logged in, show welcome and dashboard -->
        <%
            String username = (String) session.getAttribute("username");
            String role = (String) session.getAttribute("role");

            if (username != null && "teacher".equals(role)) {
        %>
            <h5 class="mb-4">Welcome, <%= username %> 👋</h5>

            <div class="row g-3 text-center">
                <div class="col-6">
                    <a href="student-register.jsp" class="btn btn-outline-light btn-custom w-100">
                        <i class="bi bi-person-plus"></i> Register Student
                    </a>
                </div>
                <div class="col-6">
                    <a href="view_attendance.jsp" class="btn btn-outline-light btn-custom w-100">
                        <i class="bi bi-calendar-check"></i> View Attendance
                    </a>
                </div>
                <div class="col-6">
                    <a href="homepage.jsp" class="btn btn-secondary btn-custom w-100">
                        <i class="bi bi-house-door"></i> Home
                    </a>
                </div>
                <div class="col-6">
                    <a href="homepage.jsp" class="btn btn-danger btn-custom w-100">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                </div>
            </div>
        <%
            } else {
        %>
            <!-- Login Form -->
            <form action="LoginServlet" method="post" class="mt-3">
                <input type="hidden" name="role" value="teacher">

                <div class="mb-3 text-start">
                    <label class="form-label">Username</label>
                    <input type="text" name="username" class="form-control" placeholder="Enter Username" required>
                </div>

                <div class="mb-4 text-start">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
                </div>

                <button type="submit" class="btn btn-primary btn-custom w-100">
                    <i class="bi bi-box-arrow-in-right"></i> Login
                </button>

                <div class="footer-links mt-3">
                    <a href="homepage.jsp"><i class="bi bi-arrow-left-circle"></i> Back to Home</a>
                </div>
            </form>
        <%
            }
        %>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
