package package_1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import Database.DatabaseConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("useremail") == null) {
            response.sendRedirect("UserLogin.jsp?error=Please login first");
            return;
        }

        String userEmail = (String) session.getAttribute("useremail");
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        if (quantity < 1) {
            quantity = 1;
        }

        try {
            Connection conn = DatabaseConnection.getConnection();
            if (conn != null) {
                String query = "UPDATE cart SET quantity = ? WHERE user_email = ? AND product_id = ?";
                PreparedStatement pstmt = conn.prepareStatement(query);
                pstmt.setInt(1, quantity);
                pstmt.setString(2, userEmail);
                pstmt.setInt(3, productId);
                pstmt.executeUpdate();
                pstmt.close();
                conn.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("Cart.jsp?message=Cart updated successfully");
    }
}

