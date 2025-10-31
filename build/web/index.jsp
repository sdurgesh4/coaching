<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registration</title>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </head> 
    <body> 
        <div class="container mt-3">
            <div class="row">
                <div class="col-5 m-auto p-3">
       <h2>Registration</h2> 
        <form action="Register" method="post">
            Name: <input type="text" name="uname" class="form-control" required="true"> <br>
            Email: <input type="email" name="email" class="form-control" required="true"> <br>
            Gender: <select name="gender" class="form-select">
                        <option value="male">Male</option> 
                        <option value="female">Female</option>
                        <option value="others">Others</option>
                    </select> <br> 
            Course: <select name="course" id="options" class="form-select" required="true">
                        <option value="">Select</option>
                        <option value="cpp">C++</option>
                        <option value="python">Python</option>
                        <option value="java">Java</option>
                      </select> <br> 
            Fees: <input type="text" name="fees" id="result" class="form-control" required="true" readonly> <br>
            Password: <input type="password" name="password" class="form-control" required="true"> <br>
            <input type="submit" value="Register" class="btn btn-primary">  <a href="login.jsp" class="btn btn-success"> Login </a>
        </form>  
            </div>
            </div>
        </div>
        <script> 
          $(document).ready(function(){
            $("#options").on("change", function(){
              let sv = $(this).val(); 
              let f = 0;
              switch(sv){
                  case "cpp": f = 8000; break;
                  case "python": f = 9000; break;
                  case "java": f = 9500; break;
              }
              $("#result").val(f);    
            });
          });
        </script>
    </body> 
</html>
