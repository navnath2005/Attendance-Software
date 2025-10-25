<%@ page import="java.sql.*, com.attendance.dao.DBConnection" %>
<%
    Connection con = DBConnection.getConnection();
    if (con != null) {
        out.println("<h3 style='color:green;'>✅ Database connected successfully!</h3>");
    } else {
        out.println("<h3 style='color:red;'>❌ Connection failed!</h3>");
    }
%>
