
import com.mysql.jdbc.PreparedStatement;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class Change extends HttpServlet {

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
        PrintWriter out = response.getWriter();  
        
        int id = Integer.parseInt(request.getParameter("id"));
        String name=request.getParameter("uname");
        String password=request.getParameter("password");
        String email=request.getParameter("email");
        String gender=request.getParameter("gender");
        String course=request.getParameter("course");
        String fees=request.getParameter("fees");
        try{  
            Class.forName("com.mysql.jdbc.Driver");  
            Connection con=(Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/coaching","root","1234");  
            PreparedStatement stmt=(PreparedStatement) con.prepareStatement("update registration set name=?, email=?, gender=?, course=?, fees=?, password=? where id=?");  
            
            stmt.setString(1,name);  
            stmt.setString(2,email);  
            stmt.setString(3,gender);  
            stmt.setString(4,course);  
            stmt.setString(5,fees);  
            stmt.setString(6,password); 
            stmt.setInt(7,id);  
            
            int i = stmt.executeUpdate();  
            if(i>0){
                RequestDispatcher rd=request.getRequestDispatcher("ViewStudent");  
                rd.include(request, response);
            }
            else{
                out.println("<html><body> alert(Error..!! <br>"+i+" record cannot updated); ");
                RequestDispatcher rd=request.getRequestDispatcher("change.jsp");  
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
