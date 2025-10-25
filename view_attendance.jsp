<%@ page import="java.sql.*, com.attendance.dao.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Attendance</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #e3f2fd, #bbdefb);
            min-height: 100vh;
        }
        .accordion-button {
            background-color: #0d6efd;
            color: white;
            font-weight: 600;
        }
        .accordion-button:not(.collapsed) {
            background-color: #0b5ed7;
            color: white;
        }
        .status-present {
            color: #198754;   /* Bootstrap green */
            font-weight: 600;
        }
        .status-absent {
            color: #dc3545;   /* Bootstrap red */
            font-weight: 600;
        }
        h2 {
            font-weight: 700;
        }
    </style>
</head>
<body>
<div class="container mt-5 mb-5">
    <h2 class="text-center mb-4 text-primary"><i class="bi bi-calendar-check"></i> Attendance Calendar</h2>

    <% 
    String msg = request.getParameter("msg");
    if (msg != null) { %>
        <div class="alert alert-success text-center"><%= msg %></div>
    <% } %>

    <div class="accordion" id="attendanceAccordion">
    <%
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(
                 "SELECT a.date, a.subject, s.student_id, s.name, a.status " +
                 "FROM attendance a JOIN students s ON a.student_id = s.student_id " +
                 "ORDER BY a.date DESC, s.student_id ASC")) {

            java.sql.Date currentDate = null;
            String currentSubject = "";
            StringBuilder tableContent = new StringBuilder();
            int accordionIndex = 0;

            while (rs.next()) {
                java.sql.Date recordDate = rs.getDate("date");
                String subject = rs.getString("subject");

                // New date or subject → new accordion section
                if (currentDate == null || !currentDate.equals(recordDate) || !currentSubject.equals(subject)) {
                    // Close previous accordion section
                    if (currentDate != null) {
                        tableContent.append("</tbody></table></div></div></div>");
                        out.println(tableContent.toString());
                        tableContent.setLength(0);
                    }

                    accordionIndex++;
                    String collapseId = "collapse" + accordionIndex;

                    // Accordion header
                    out.println("<div class='accordion-item mb-2'>");
                    out.println("<h2 class='accordion-header' id='heading" + accordionIndex + "'>");
                    out.println("<button class='accordion-button collapsed' type='button' data-bs-toggle='collapse' data-bs-target='#" + collapseId + "'>");
                    out.println("<i class='bi bi-calendar-event me-2'></i> Date: " + recordDate + " | Subject: " + subject);
                    out.println("</button></h2>");
                    out.println("<div id='" + collapseId + "' class='accordion-collapse collapse' data-bs-parent='#attendanceAccordion'>");
                    out.println("<div class='accordion-body p-3'>");
                    tableContent.append("<table class='table table-bordered text-center align-middle'><thead class='table-primary'><tr><th>Student ID</th><th>Name</th><th>Status</th></tr></thead><tbody>");

                    currentDate = recordDate;
                    currentSubject = subject;
                }

                // Color the status
                String status = rs.getString("status");
                String statusClass = status.equalsIgnoreCase("Present") ? "status-present" : "status-absent";

                tableContent.append("<tr>")
                            .append("<td>").append(rs.getInt("student_id")).append("</td>")
                            .append("<td>").append(rs.getString("name")).append("</td>")
                            .append("<td class='").append(statusClass).append("'>").append(status).append("</td>")
                            .append("</tr>");
            }

            // Close last table
            if (currentDate != null) {
                tableContent.append("</tbody></table></div></div></div>");
                out.println(tableContent.toString());
            }

        } catch (Exception e) {
            out.println("<div class='text-danger text-center'>Error: " + e.getMessage() + "</div>");
            e.printStackTrace();
        }
    %>
    </div>

    <div class="mt-4 text-center">
      <!--   <a href="attendance.jsp" class="btn btn-secondary btn-lg"> 
            <i class="bi bi-arrow-left"></i> Back to Mark Attendance
        </a> -->
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
