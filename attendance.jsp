<%@ page import="java.sql.*, com.attendance.dao.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Mark Attendance | College Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
/* Smooth fade transition for row background */
tr {
    transition: background-color 0.6s ease;
}

/* Highlight colors */
.present-row {
    background-color: #d1e7dd !important; /* soft green */
}
.absent-row {
    background-color: #f8d7da !important; /* soft red */
}

/* Text labels */
.label-present {
    color: #198754;
    font-weight: 500;
    margin-left: 4px;
}
.label-absent {
    color: #dc3545;
    font-weight: 500;
    margin-left: 4px;
}
</style>
    
</head>
<body>
<div class="container mt-5">
    <div class="card p-4">
        <h2 class="text-center mb-4 text-primary">Mark Attendance</h2>

        <form action="attendance" method="post">
            <div class="row mb-3">
                <div class="col-md-6">
                    <label>Subject:</label>
                    <input type="text" name="subject" class="form-control" placeholder="Enter subject name" required>
                </div>
                <div class="col-md-6">
                    <label>Date:</label>
                    <input type="date" name="date" class="form-control" required>
                </div>
            </div>

            <table class="table table-bordered text-center">
                <thead class="table-primary">
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Class</th>
                        <th>Department</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                <%
                try (Connection con = DBConnection.getConnection();
                     Statement st = con.createStatement();
                     ResultSet rs = st.executeQuery("SELECT * FROM students ORDER BY student_id ASC")) {

                    while(rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("student_id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("class") %></td>
                    <td><%= rs.getString("department") %></td>
                    <td>
                       <div class="form-check form-check-inline">
                       <input type="radio" name="status_<%= rs.getInt("student_id") %>" value="Present" required>
                       <label class="label-present">Present</label>
                   </div>
                       <div class="form-check form-check-inline">
                       <input type="radio" name="status_<%= rs.getInt("student_id") %>" value="Absent">
                      <label class="label-absent">Absent</label>
                  </div>
               </td>
               </tr>
                <%
                    }
                } catch(Exception e) {
                    out.println("<tr><td colspan='5' class='text-danger'>"+e.getMessage()+"</td></tr>");
                }
                %>
                </tbody>
            </table>
            <div class="mt-3 d-flex justify-content-between"> 
            <a href="add_student.jsp" class="btn btn-secondary btn-custom">
             <i class="bi bi-arrow-left"></i> Back </a> 
             <a href="view_attendance.jsp" class="btn btn-primary btn-custom">
              Next Page <i class="bi bi-arrow-right"></i> </a> </div>

            <div class="mt-3 text-center">
                <button type="submit" class="btn btn-success">Submit Attendance</button>
                
            </div>
            
        </form>
    </div>
</div>
<script>
document.addEventListener("DOMContentLoaded", () => {
    const radios = document.querySelectorAll("input[type='radio']");
    
    radios.forEach(radio => {
        radio.addEventListener("change", (e) => {
            const row = e.target.closest("tr");
            
            // Remove any previous color
            row.classList.remove("present-row", "absent-row");
            
            // Add color based on selection
            if (e.target.value === "Present") {
                row.classList.add("present-row");
            } else if (e.target.value === "Absent") {
                row.classList.add("absent-row");
            }
        });
    });
});
</script>

</body>
</html>
