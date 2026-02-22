import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.net.URLEncoder;

@WebServlet("/DataServlet")
public class DataServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String fname = request.getParameter("firstname");
        String lname = request.getParameter("lastname");
        String email = request.getParameter("email");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("phone");
        String position = request.getParameter("age");
        String start = request.getParameter("dob");
        String address = request.getParameter("address");
        String more = request.getParameter("message");

        String dburl = "jdbc:mysql://localhost:3306/nova_infotech";
        String dbuser = "root";
        String dbpass = "eit123";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dburl, dbuser, dbpass);
            String sql = "INSERT INTO info(fname,lname,email,gender,phone,position,start,address,more) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, fname);
            stmt.setString(2, lname);
            stmt.setString(3, email);
            stmt.setString(4, gender);
            stmt.setString(5, phone);
            stmt.setString(6, position);
            stmt.setString(7, start);
            stmt.setString(8, address);
            stmt.setString(9, more);
            stmt.executeUpdate();
            conn.close();

            HttpSession session = request.getSession();
            session.setAttribute("username", fname + " " + lname);
            session.setAttribute("email", email);

            String encodedName = URLEncoder.encode(fname + " " + lname, "UTF-8");
            Cookie userCookie = new Cookie("username", encodedName);
            userCookie.setMaxAge(60 * 60); 
            response.addCookie(userCookie);

            response.sendRedirect("thankyou.jsp");

        } catch (Exception excp) {
            response.getWriter().write("Error occurred: " + excp);
        }
    }
}
