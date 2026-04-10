package package_1;

import package_2.CartItem;
import Database.DatabaseConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class OrderService {

    public boolean saveOrder(int userId, List<CartItem> cart, String address, String paymentMode) {
        Connection con = DatabaseConnection.getConnection();
        if (con == null) {
            System.out.println("Database connection failed.");
            return false;
        }

        try {
            con.setAutoCommit(false);
            System.out.println("Transaction started...");

            for (CartItem item : cart) {
                System.out.println("Processing product: " + item.getProductName());

                if (!doesUserExist(con, userId) || !doesProductExist(con, item.getProductId())) {
                    System.out.println("Error: User ID or Product ID does not exist.");
                    return false;
                }

                if (!hasSufficientStock(con, item.getProductId(), item.getQuantity())) {
                    System.out.println("Error: Insufficient stock for " + item.getProductName());
                    return false;
                }

                // Insert order
                String orderQuery = "INSERT INTO orders (user_id, product_id, quantity, total_price, address, payment_method, order_status, order_date) VALUES (?, ?, ?, ?, ?, ?, 'Pending', NOW())";
                try (PreparedStatement orderStmt = con.prepareStatement(orderQuery)) {
                    orderStmt.setInt(1, userId);
                    orderStmt.setInt(2, item.getProductId());
                    orderStmt.setInt(3, item.getQuantity());
                    orderStmt.setDouble(4, item.getPrice() * item.getQuantity());
                    orderStmt.setString(5, address);
                    orderStmt.setString(6, paymentMode);
                    orderStmt.executeUpdate();
                }

                // Insert into cart (optional, can be removed if unnecessary)
                String cartQuery = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, ?)";
                try (PreparedStatement cartStmt = con.prepareStatement(cartQuery)) {
                    cartStmt.setInt(1, userId);
                    cartStmt.setInt(2, item.getProductId());
                    cartStmt.setInt(3, item.getQuantity());
                    cartStmt.executeUpdate();
                }

                // Update stock
                String stockUpdateQuery = "UPDATE products SET stock = stock - ? WHERE id = ?";
                try (PreparedStatement stockUpdateStmt = con.prepareStatement(stockUpdateQuery)) {
                    stockUpdateStmt.setInt(1, item.getQuantity());
                    stockUpdateStmt.setInt(2, item.getProductId());
                    stockUpdateStmt.executeUpdate();
                }
            }

            con.commit();
            System.out.println("Transaction committed successfully!");
            return true;

        } catch (SQLException e) {
            System.out.println("SQL Exception: " + e.getMessage());
            e.printStackTrace();
            try {
                if (con != null) con.rollback();
                System.out.println("Transaction rolled back due to an error.");
            } catch (SQLException rollbackEx) {
                rollbackEx.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (con != null) {
                    con.setAutoCommit(true);
                    con.close();
                }
            } catch (SQLException closeEx) {
                closeEx.printStackTrace();
            }
        }
    }

    private boolean doesUserExist(Connection con, int userId) throws SQLException {
        String query = "SELECT id FROM users WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(query)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }
        }
    }

    private boolean doesProductExist(Connection con, int productId) throws SQLException {
        String query = "SELECT id FROM products WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(query)) {
            stmt.setInt(1, productId);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }
        }
    }

    private boolean hasSufficientStock(Connection con, int productId, int quantity) throws SQLException {
        String query = "SELECT stock FROM products WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(query)) {
            stmt.setInt(1, productId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("stock") >= quantity;
                }
            }
        }
        return false;
    }
}
