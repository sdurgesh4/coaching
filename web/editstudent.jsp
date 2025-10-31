<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    Integer id = (Integer) request.getAttribute("studentId");
    String studentId = String.valueOf(id);  
    
    if(studentId == null || studentId.isEmpty()){
        out.println("<h3 style='color:red;'>No Student ID provided!</h3>");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/coaching";
    String user = "root";
    String pass = "1234";

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String name="", email="", gender="", course="", fees="", password="";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);

        ps = con.prepareStatement("SELECT * FROM registration WHERE id=?");
        ps.setString(1, studentId);
        rs = ps.executeQuery();

        if(rs.next()){
            name = rs.getString("name");
            email = rs.getString("email");
            gender = rs.getString("gender");
            course = rs.getString("course");
            fees = rs.getString("fees");
            password = rs.getString("password");
        } else {
            out.println("<h3 style='color:red;'>Student not found!</h3>");
            return;
        }
    } catch(Exception e){
        out.println("<p style='color:red;'>Error: "+ e.getMessage() +"</p>");
    } finally {
        if(rs!=null) try{rs.close();}catch(Exception e){}
        if(ps!=null) try{ps.close();}catch(Exception e){}
        if(con!=null) try{con.close();}catch(Exception e){}
    }
%>

<!DOCTYPE html>
<html>
<head>
  <title>Edit Student</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
  <h2>Edit Student Details</h2>
  <form action="UpdateStudentServlet" method="post" class="mt-3">
    
    <input type="hidden" name="id" value="<%= studentId %>">

    <div class="mb-3">
      <label class="form-label">Name</label>
      <input type="text" name="name" class="form-control" value="<%= name %>" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Email</label>
      <input type="email" name="email" class="form-control" value="<%= email %>" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Gender</label>
      <select name="gender" class="form-select" required>
        <option value="male" <%= gender.equals("male") ? "selected" : "" %>>Male</option>
        <option value="female" <%= gender.equals("female") ? "selected" : "" %>>Female</option>
        <option value="others" <%= gender.equals("others") ? "selected" : "" %>>Others</option>
      </select>
    </div>

    <div class="mb-3">
      <label class="form-label">Course</label>
      <select name="course" class="form-select" required>
        <option value="cpp" <%= course.equals("cpp") ? "selected" : "" %>>C++</option>
        <option value="python" <%= course.equals("python") ? "selected" : "" %>>Python</option>
        <option value="java" <%= course.equals("java") ? "selected" : "" %>>Java</option>
      </select>
    </div>

    <div class="mb-3">
      <label class="form-label">Fees</label>
      <input type="text" name="fees" class="form-control" value="<%= fees %>" readonly>
    </div>

    <div class="mb-3">
      <label class="form-label">Password</label>
      <input type="password" name="password" class="form-control" value="<%= password %>" required>
    </div>

    <button type="submit" class="btn btn-success">Update</button>
    <a href="studentdashboard.jsp?id=<%= studentId %>" class="btn btn-secondary">Cancel</a>
  </form>
</div>
</body>
</html>
