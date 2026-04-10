package package_1;



import Database.DatabaseConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;


@WebServlet("/UserSignUpServlet")
public class UserSignUpServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobileNumber = request.getParameter("mobileNumber");
        String securityQuestion = request.getParameter("securityQuestion");
        String answer = request.getParameter("answer");
        String password = request.getParameter("password");

        try {
            Connection conn = DatabaseConnection.getConnection();
            String query = "INSERT INTO users (name, email, mobile_number, security_question, answer, password) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, mobileNumber);
            pstmt.setString(4, securityQuestion);
            pstmt.setString(5, answer);
            pstmt.setString(6, password);

            int row = pstmt.executeUpdate();
            if (row > 0) {
                response.sendRedirect("UserLogin.jsp?success=registered");
            } else {
                response.sendRedirect("UserSignUp.jsp?error=registration_failed");
            }
            pstmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("UserSignUp.jsp?error=exception");
        }
    }
}

