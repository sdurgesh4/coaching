<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<% 
    String studentId = request.getParameter("studentId");
    /*
    Integer id = (Integer) request.getAttribute("studentId");
    String studentId = String.valueOf(id);  
    */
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
  <title>Student Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">

  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2>Welcome, <%= name %></h2>
    
    <a href="editstudent.jsp?id=<%= studentId %>" class="btn btn-warning">Edit</a>
  </div>

  <div class="card shadow-lg rounded-3">
    <div class="card-body">
      <table class="table table-bordered">
        <tr><th>ID</th><td><%= studentId %></td></tr>
        <tr><th>Name</th><td><%= name %></td></tr>
        <tr><th>Email</th><td><%= email %></td></tr>
        <tr><th>Gender</th><td><%= gender %></td></tr>
        <tr><th>Course</th><td><%= course %></td></tr>
        <tr><th>Fees</th><td><%= fees %></td></tr>
        <tr><th>Password</th><td><%= password %></td></tr>
      </table>
    </div>
  </div>

</div>
</body>
</html>
