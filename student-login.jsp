<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard | College Portal</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            height: 100vh;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #0b2650, #4e73df, #a3bffa);
            font-family: 'Segoe UI', sans-serif;
        }

        .dashboard-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(15px);
            border-radius: 25px;
            padding: 40px 30px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            color: #fff;
            text-align: center;
        }

        h2 {
            font-weight: 700;
            margin-bottom: 35px;
            text-shadow: 1px 1px 5px rgba(0,0,0,0.3);
        }

        .btn-custom {
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
            margin-bottom: 15px;
        }

        .btn-custom:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.3);
        }

        .btn-view { background-color: #1d4ed8; color: #fff; }
        .btn-view:hover { background-color: #2563eb; }

        .btn-logout { background-color: #dc2626; color: #fff; }
        .btn-logout:hover { background-color: #ef4444; }
    </style>
</head>
<body>
       <%
    String msg = request.getParameter("msg");
    if (msg != null) {
%>
<script>
    alert("<%= msg %>");
</script>
<%
    }
%>
       
    <div class="dashboard-card">
        <h2>Welcome, ${sessionScope.username}</h2>

        <div class="d-grid">
            <!-- View Attendance Report -->
            <a href="view_attendance.jsp" class="btn btn-view btn-custom">
                <i class="bi bi-calendar-check"></i> View Attendance Report
            </a>

            <!-- Logout -->
            <a href="homepage.jsp" class="btn btn-logout btn-custom">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
