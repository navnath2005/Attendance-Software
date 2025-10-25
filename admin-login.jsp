<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | College Portal</title>

<!-- Bootstrap & Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

<style>
/* ================= Background ================= */
body {
    height: 100vh;
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(-45deg, #0b2650, #4e73df, #a3bffa, #c3dafe);
    background-size: 400% 400%;
    animation: gradientBG 15s ease infinite;
    font-family: 'Segoe UI', sans-serif;
    color: #fff;
}
@keyframes gradientBG {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

/* ================= Glass Card ================= */
.dashboard-card {
    background: rgba(255, 255, 255, 0.12);
    backdrop-filter: blur(25px);
    border-radius: 25px;
    padding: 40px 35px;
    width: 95%;
    max-width: 520px;
    text-align: center;
    box-shadow: 0 10px 35px rgba(0,0,0,0.3);
    animation: fadeIn 0.8s ease-in-out;
}
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(25px); }
    to { opacity: 1; transform: translateY(0); }
}

.dashboard-card h2 {
    font-weight: 700;
    font-size: 1.9rem;
    margin-bottom: 5px;
}
.dashboard-card p {
    font-size: 1rem;
    margin-bottom: 30px;
    color: #f8f9fa;
}
.dashboard-card img {
    width: 85px;
    margin-bottom: 20px;
}

/* ================= Buttons ================= */
.btn-custom {
    width: 100%;
    font-weight: 600;
    border-radius: 12px;
    padding: 12px;
    transition: all 0.3s ease;
    margin-bottom: 15px;
}
.btn-custom i {
    margin-right: 6px;
    transition: transform 0.3s ease;
}
.btn-custom:hover i {
    transform: scale(1.2);
}
.btn-custom:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(255,255,255,0.3);
}
.btn-success { background-color: #16a34a; border: none; }
.btn-warning { background-color: #eab308; border: none; color: #000; }
.btn-info    { background-color: #0ea5e9; border: none; }
.btn-secondary { background-color: #64748b; border: none; }

/* ================= Logout Button ================= */
.logout-btn {
    position: absolute;
    top: 25px;
    right: 40px;
    background: rgba(255,255,255,0.25);
    border: none;
    color: #fff;
    padding: 8px 20px;
    border-radius: 25px;
    font-weight: 600;
    transition: all 0.3s ease;
}
.logout-btn:hover {
    background: rgba(255,255,255,0.4);
    color: #000;
}
</style>
</head>
<body>

<!-- Logout Button -->
<a href="homepage.jsp" class="logout-btn">
    <i class="fa-solid fa-right-from-bracket"></i> Logout
</a>

<!-- Dashboard Card -->
<div class="dashboard-card">
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Admin">
    <h2>Welcome, ${sessionScope.username} 👋</h2>
    <p>Manage and monitor your college operations efficiently</p>

    <!-- Action Buttons -->
    <div class="row text-center">
        <div class="col-6">
            <a href="student-register.jsp" class="btn btn-success btn-custom">
                <i class="fa-solid fa-user-plus"></i> Register Student
            </a>
        </div>
        <div class="col-6">
            <a href="view_attendance.jsp" class="btn btn-warning btn-custom">
                <i class="fa-solid fa-calendar-check"></i> View Attendance
            </a>
        </div>
        <div class="col-6">
            <a href="attendance.jsp" class="btn btn-info btn-custom">
                <i class="fa-solid fa-pen-to-square"></i> Mark Attendance
            </a>
        </div>
        <div class="col-6">
            <a href="homepage.jsp" class="btn btn-secondary btn-custom">
                <i class="fa-solid fa-house"></i> Back to Home
            </a>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
