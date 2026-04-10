package package_1;

import Database.DatabaseConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet("/UserLoginServlet")
public class UserLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger LOGGER = Logger.getLogger(UserLoginServlet.class.getName());

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("useremail");
        String password = request.getParameter("password");

        if (email == null || password == null || email.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect("UserLogin.jsp?error=empty_fields");
            return;
        }

        try (Connection conn = DatabaseConnection.getConnection()) {
            if (conn == null) {
                LOGGER.log(Level.SEVERE, "Database connection failed.");
                response.sendRedirect("UserLogin.jsp?error=db_connection_failed");
                return;
            }

            String query = "SELECT id, name FROM users WHERE email = ? AND password = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(query)) {
                pstmt.setString(1, email);
                pstmt.setString(2, password);

                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        HttpSession session = request.getSession();
                        session.setAttribute("useremail", email);
                        session.setAttribute("username", rs.getString("name"));
                        session.setAttribute("userId", rs.getInt("id")); // Critical - set userId in session
                        response.sendRedirect("userDashboard.jsp");
                    } else {
                    	
                        LOGGER.log(Level.WARNING, "Invalid login attempt for email: {0}", email);
                        response.sendRedirect("UserLogin.jsp?error=invalid_credentials");
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error during login", e);
            response.sendRedirect("UserLogin.jsp?error=exception");
        }
    }
}