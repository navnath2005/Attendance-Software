<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title> attendance</title>
</head>
<body>
<form action="ImportStudents" method="post" enctype="multipart/form-data">
    <input type="file" name="studentFile" accept=".csv, .xlsx" required>
    <button type="submit">Upload Students</button>
</form>

</body>
</html>