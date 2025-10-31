import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class ViewStudent extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
        response.setContentType("text/html");  
        PrintWriter out = response.getWriter();  
        out.println("<html><head> <meta charset=\"utf-8\">\n" +
"        <meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n" +
"        <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css\" rel=\"stylesheet\">\n" +
"        <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js\"></script>\n" +
"      </head><body> <div class=\"container\">");
        HttpSession session = request.getSession(false);  
        String n = (String)session.getAttribute("uname"); 
        
        out.print("Welcome to Dashboard<br>Hi <b>"+n+"</b><hr><form action=\"change.jsp\" method=\"post\">\n" +
"    <input type=\"submit\" value=\"Edit\" class=\"btn btn-success\">\n" +
"</form><table class=\"table table-striped table-hover\" width='100%'>");
        try{  
            Class.forName("com.mysql.jdbc.Driver");  
            Connection con=(Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/coaching","root","1234");  
            Statement stmt=con.createStatement();  
            ResultSet rs=stmt.executeQuery("select * from registration");  
            out.println("<tr class=\"table-info\"><b><th >Id</td><th>User Name</td><th>Email</td><th>Gender</td><th>Course</td><th>Fees</td></b></tr>");
            
            while(rs.next()){
                out.println("<tr><b><td>"+rs.getString(1)+"</td><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"</td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td>"+rs.getString(6)+"</td></b></tr>");
            } 
            out.print("</table></div></body></html>");
            con.close();
        }catch(Exception e){
            System.out.println(e);
        }
    }
    
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
