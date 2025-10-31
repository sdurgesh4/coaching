<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </head>
    <body> 
        <div class="container mt-3">
            <div class="row">
                <div class="col-5 m-auto p-3">
        <h2>Login</h2>
        <form action="Login" method="post">
            Name: <input type="text" name="uname" class="form-control" required="true"> <br>
            Password: <input type="password" name="password" class="form-control" required="true"> <br>
            <input type="submit" value="Login" class="btn btn-primary"> 
            <input type="reset" value="Reset" class="btn btn-success">
        </form>  
             </div>
            </div>
        </div>
    </body>
</html>
