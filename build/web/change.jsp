<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>Registration</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
</head>
<body>

<%
    // JDBC setup
    String url = "jdbc:mysql://localhost:3306/coaching";
    String user = "root";
    String pass = "1234";
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null, rs2 = null;

    String selectedId = request.getParameter("id");

    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);

        ps = con.prepareStatement("SELECT id FROM registration");
        rs = ps.executeQuery();
        
        if (selectedId != null && !selectedId.isEmpty()) {
            ps = con.prepareStatement("SELECT * FROM registration WHERE id=?");
            ps.setString(1, selectedId);
            rs2 = ps.executeQuery();
        }
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: "+ e.getMessage() +"</p>");
    }
%>

<div class="container mt-4">
  <div class="col-6 m-auto p-3 border rounded shadow">
    <h3 class="mb-3">Update Details</h3>

    <!-- Form 1: Select ID -->
    <form method="get">
      <label>ID:</label>
      <select name="id" class="form-select mb-3" onchange="this.form.submit()">
        <option value="">Select ID</option>
        <%
          while(rs.next()) {
              String id = rs.getString("id");
        %>
          <option value="<%=id%>" <%= (id.equals(selectedId)) ? "selected" : "" %>>
            <%=id%>
          </option> 
        <%
          }
        %>
      </select>
    </form>

    <!-- Form 2: Update fields -->
    <%
      if(rs2 != null && rs2.next()) {
    %>
      <form action="Change" method="post">
        <input type="hidden" name="id" value="<%=rs2.getString("id")%>">

        <label>Name:</label>
        <input type="text" name="uname" class="form-control mb-3" 
               value="<%=rs2.getString("name")%>" required>

        <label>Email:</label>
        <input type="email" name="email" class="form-control mb-3" 
               value="<%=rs2.getString("email")%>" required>

        <label>Gender:</label>
        <select name="gender" class="form-select mb-3">
          <option value="">Select</option>
          <option value="male"   <%= rs2.getString("gender").equals("male")?"selected":"" %>>Male</option>
          <option value="female" <%= rs2.getString("gender").equals("female")?"selected":"" %>>Female</option>
          <option value="others" <%= rs2.getString("gender").equals("others")?"selected":"" %>>Others</option>
        </select>

        <label>Course:</label>
        <select name="course" id="options" class="form-select mb-3" required>
          <option value="">Select</option>
          <option value="cpp"    <%= rs2.getString("course").equals("cpp")?"selected":"" %>>C++</option>
          <option value="python" <%= rs2.getString("course").equals("python")?"selected":"" %>>Python</option>
          <option value="java"   <%= rs2.getString("course").equals("java")?"selected":"" %>>Java</option>
        </select>

        <label>Fees:</label>
        <input type="text" name="fees" id="result" class="form-control mb-3" 
               value="<%=rs2.getString("fees")%>" readonly required>

        <label>Password:</label>
        <input type="password" name="password" class="form-control mb-3" 
               value="<%=rs2.getString("password")%>" required>

        <button type="submit" class="btn btn-primary">Update</button> 
      </form>
    <%
      }
    %>
    
  </div>
</div>

<script>
  $("#options").on("change", function(){
    let fees = {cpp:8000, python:9000, java:9500}[$(this).val()] || 0;
    $("#result").val(fees);
  });
</script>

<%
    // Close resources
    if(rs!=null) rs.close();
    if(rs2!=null) rs2.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
%>
</body>
</html>
