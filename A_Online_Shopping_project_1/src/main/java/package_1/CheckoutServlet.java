package package_1;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;
import java.util.List;
import package_2.CartItem;
import Database.DatabaseConnection;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("UserLogin.jsp?error=Please login to place an order");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp?message=Cart is empty!");
            return;
        }

        String address = request.getParameter("address");
        String paymentMode = request.getParameter("paymentMode");

        if (address == null || address.trim().isEmpty()) {
            response.sendRedirect("cart.jsp?error=Please enter a valid address");
            return;
        }

        Connection con = null;
        try {
            con = DatabaseConnection.getConnection();
            if (con == null) {
                response.sendRedirect("cart.jsp?error=Database connection issue");
                return;
            }

            con.setAutoCommit(false);

            String orderQuery = "INSERT INTO orders (user_id, product_id, quantity, total_price, address, payment_method) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement orderStmt = con.prepareStatement(orderQuery, PreparedStatement.RETURN_GENERATED_KEYS);

            String stockUpdateQuery = "UPDATE products SET stock = stock - ? WHERE id = ?";
            PreparedStatement stockUpdateStmt = con.prepareStatement(stockUpdateQuery);

            String clearCartQuery = "DELETE FROM cart WHERE user_id = ?";
            PreparedStatement clearCartStmt = con.prepareStatement(clearCartQuery);

            double totalAmount = 0;

            for (CartItem item : cart) {
                if (!doesRecordExist(con, "users", userId) || !doesRecordExist(con, "products", item.getProductId())) {
                    con.rollback();
                    response.sendRedirect("cart.jsp?error=Invalid user or product");
                    return;
                }

                if (!hasSufficientStock(con, item.getProductId(), item.getQuantity())) {
                    con.rollback();
                    response.sendRedirect("cart.jsp?error=Insufficient stock for " + item.getProductName());
                    return;
                }

                double totalPrice = item.getPrice() * item.getQuantity();
                totalAmount += totalPrice;

                orderStmt.setInt(1, userId);
                orderStmt.setInt(2, item.getProductId());
                orderStmt.setInt(3, item.getQuantity());
                orderStmt.setDouble(4, totalPrice);
                orderStmt.setString(5, address);
                orderStmt.setString(6, paymentMode);
                orderStmt.addBatch();

                stockUpdateStmt.setInt(1, item.getQuantity());
                stockUpdateStmt.setInt(2, item.getProductId());
                stockUpdateStmt.addBatch();
            }

            orderStmt.executeBatch();
            stockUpdateStmt.executeBatch();

            clearCartStmt.setInt(1, userId);
            clearCartStmt.executeUpdate();

            con.commit();

            session.setAttribute("orderedItems", cart);
            session.setAttribute("totalAmount", totalAmount);
            session.removeAttribute("cart");

            RequestDispatcher dispatcher = request.getRequestDispatcher("orderSuccess.jsp");
            dispatcher.forward(request, response);
        } catch (SQLException e) {
            try {
                if (con != null) con.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=Order failed: " + e.getMessage());
        } finally {
            try {
                if (con != null) {
                    con.setAutoCommit(true);
                    con.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    private boolean doesRecordExist(Connection con, String table, int id) throws SQLException {
        String query = "SELECT id FROM " + table + " WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(query)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }
        }
    }

    private boolean hasSufficientStock(Connection con, int productId, int quantity) throws SQLException {
        String query = "SELECT stock FROM products WHERE id = ? AND stock >= ?";
        try (PreparedStatement stmt = con.prepareStatement(query)) {
            stmt.setInt(1, productId);
            stmt.setInt(2, quantity);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }
        }
    }
}
