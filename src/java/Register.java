import com.mysql.jdbc.Connection;
import com.mysql.jdbc.PreparedStatement;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class Register extends HttpServlet {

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
        
        String name=request.getParameter("uname");
        String password=request.getParameter("password");
        String email=request.getParameter("email");
        String gender=request.getParameter("gender");
        String course=request.getParameter("course");
        String fees=request.getParameter("fees");
        
        try{  
            Class.forName("com.mysql.jdbc.Driver");  
            Connection con=(Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/coaching","root","1234");  
            PreparedStatement stmt=(PreparedStatement) con.prepareStatement("insert into registration (name, email, gender, course, fees, password) values(?,?,?,?,?,?)");  
            
            stmt.setString(1,name);  
            stmt.setString(2,email);  
            stmt.setString(3,gender);  
            stmt.setString(4,course);  
            stmt.setString(5,fees);  
            stmt.setString(6,password);  
            
            int i=stmt.executeUpdate();  
            out.println(i+" records inserted");  
            out.println("<html><body> alert("+i+" successfully registered);");
            RequestDispatcher rd=request.getRequestDispatcher("login.jsp");  
            rd.forward(request, response);
            
            con.close();  
            
            }catch(Exception e){ out.println(e); }  

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
