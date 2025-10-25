<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration | College Portal</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #f0f4f8, #d9e4f5);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 500px;
        }

        h2 {
            color: #0d6efd;
            font-weight: 700;
        }

        .btn-custom {
            border-radius: 10px;
            font-weight: 500;
            transition: 0.3s;
        }

        .btn-custom:hover {
            transform: scale(1.03);
        }

        /* Red star for mandatory fields */
        .required::after {
            content: " *";
            color: red;
        }
    </style>
</head>

<body>
    <div class="container">
        <div class="col-md-6 mx-auto">
            <div class="card p-4 mt-5">
                <h2 class="text-center mb-4"><i class="bi bi-person-plus-fill"></i> Student Registration</h2>

                <form action="RegisterStudentServlet" method="post" id="registrationForm" onsubmit="return validateForm()">
                    <!-- Student Name -->
                    <div class="mb-3">
                        <label class="form-label required">Full Name</label>
                        <input type="text" name="name" class="form-control" placeholder="Enter full name" required>
                    </div>

                    <!-- PRN Number -->
                    <div class="mb-3">
                        <label class="form-label required">PRN Number</label>
                        <input type="text" name="prn" class="form-control" placeholder="Enter PRN number" required pattern="[A-Za-z0-9]+" title="Enter a valid PRN number">
                    </div>

                    <!-- Phone Number -->
                    <div class="mb-3">
                        <label class="form-label required">Phone Number</label>
                        <input type="tel" name="phone" class="form-control" placeholder="Enter phone number" required pattern="[0-9]{10}" title="Enter 10-digit phone number">
                    </div>

                    <!-- Email ID -->
                    <div class="mb-3">
                        <label class="form-label required">Email ID</label>
                        <input type="email" name="email" class="form-control" placeholder="Enter email id" required>
                    </div>

                    <!-- Password -->
                    <div class="mb-3">
                        <label class="form-label required">Password</label>
                        <input type="password" name="password" id="password" class="form-control" placeholder="Enter password" required minlength="6" title="Password must be at least 6 characters">
                    </div>

                    <!-- Confirm Password -->
                    <div class="mb-3">
                        <label class="form-label required">Confirm Password</label>
                        <input type="password" name="confirm_password" id="confirm_password" class="form-control" placeholder="Confirm password" required>
                    </div>

                    <!-- Buttons -->
                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary btn-custom">
                            <i class="bi bi-check-circle"></i> Register
                        </button>

                        <a href="attendance.jsp" class="btn btn-outline-secondary btn-custom">
                            <i class="bi bi-arrow-left-circle"></i> Back to Home
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- JavaScript validation -->
    <script>
        function validateForm() {
            const pwd = document.getElementById('password').value;
            const confirmPwd = document.getElementById('confirm_password').value;

            if (pwd !== confirmPwd) {
                alert('❌ Password and Confirm Password do not match!');
                return false; // prevent form submission
            }
            return true; // allow form submission
        }
    </script>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
