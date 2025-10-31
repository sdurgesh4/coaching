
import com.mysql.jdbc.Connection;
import com.mysql.jdbc.PreparedStatement;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class Login extends HttpServlet {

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
        String pass=request.getParameter("password");
        int f=0;
        try{  
            Class.forName("com.mysql.jdbc.Driver");  
            Connection con=(Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/coaching","root","1234");  
            Statement stmt=con.createStatement();  
            ResultSet rs=stmt.executeQuery("select * from registration");  
            while(rs.next())  
            { 
                if( name.equals(rs.getString(2)) && pass.equals(rs.getString(7)) ){
                    HttpSession session=request.getSession();  
                    session.setAttribute("uname",rs.getString(2)); 
                    session.setAttribute("id",rs.getInt(1)); 
                    f=1;
                    break;
                } 
            } 
            if(name.equals("admin") && pass.equals("admin123")){
                RequestDispatcher rd=request.getRequestDispatcher("ViewStudent");
                rd.forward(request, response);
            } 
            else if( f==1 ){
                    RequestDispatcher rd=request.getRequestDispatcher("dashboard.jsp");
                    rd.forward(request, response);
                } 
            else{ 
                    out.println("login fail..!! try again");
                    RequestDispatcher rd=request.getRequestDispatcher("login.jsp");
                    rd.include(request, response);
                }
            con.close();  
            
            }catch(Exception e){ out.println(e); }  
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
