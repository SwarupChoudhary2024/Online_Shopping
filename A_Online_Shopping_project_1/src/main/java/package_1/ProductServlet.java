package package_1;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import Database.DatabaseConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/ProductServlet")
@MultipartConfig(maxFileSize = 16177215) // Allow file uploads up to ~16MB
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            deleteProduct(request, response);
        } else {
            saveOrUpdateProduct(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("AdminDashboard.jsp?error=GET method not allowed for this operation");
    }

    private void saveOrUpdateProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try (Connection conn = DatabaseConnection.getConnection()) {
            int id = request.getParameter("id") != null ? Integer.parseInt(request.getParameter("id")) : -1;
            String name = request.getParameter("name");
            String type = request.getParameter("type");
            String category = request.getParameter("category");
            double mrp = Double.parseDouble(request.getParameter("mrp"));
            double price = Double.parseDouble(request.getParameter("price"));
            int discount = Integer.parseInt(request.getParameter("discount"));

            Part filePart = request.getPart("imageFile");
            String fileName = filePart != null && filePart.getSize() > 0 ? filePart.getSubmittedFileName() : null;
            String imageUrl = null;

            if (fileName != null) {
                String uploadPath = getServletContext().getRealPath("/") + "images" + File.separator + fileName;
                File uploadDir = new File(getServletContext().getRealPath("/") + "images");

                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }

                try (InputStream fileContent = filePart.getInputStream()) {
                    Files.copy(fileContent, new File(uploadPath).toPath(), StandardCopyOption.REPLACE_EXISTING);
                }

                imageUrl = "images/" + fileName;
            }

            String query;
            PreparedStatement pstmt;

            if (id > 0) {
                if (imageUrl != null) {
                    query = "UPDATE products SET name=?, type=?, category=?, mrp=?, price=?, discount=?, image_url=? WHERE id=?";
                    pstmt = conn.prepareStatement(query);
                    pstmt.setString(1, name);
                    pstmt.setString(2, type);
                    pstmt.setString(3, category);
                    pstmt.setDouble(4, mrp);
                    pstmt.setDouble(5, price);
                    pstmt.setInt(6, discount);
                    pstmt.setString(7, imageUrl);
                    pstmt.setInt(8, id);
                } else {
                    query = "UPDATE products SET name=?, type=?, category=?, mrp=?, price=?, discount=? WHERE id=?";
                    pstmt = conn.prepareStatement(query);
                    pstmt.setString(1, name);
                    pstmt.setString(2, type);
                    pstmt.setString(3, category);
                    pstmt.setDouble(4, mrp);
                    pstmt.setDouble(5, price);
                    pstmt.setInt(6, discount);
                    pstmt.setInt(7, id);
                }

                int updated = pstmt.executeUpdate();
                response.sendRedirect(updated > 0 ? "AdminDashboard.jsp?success=Product updated successfully" : "EditProduct.jsp?id=" + id + "&error=Update failed");
            } else {
                query = "INSERT INTO products (name, type, category, mrp, price, discount, image_url) VALUES (?, ?, ?, ?, ?, ?, ?)";
                pstmt = conn.prepareStatement(query);
                pstmt.setString(1, name);
                pstmt.setString(2, type);
                pstmt.setString(3, category);
                pstmt.setDouble(4, mrp);
                pstmt.setDouble(5, price);
                pstmt.setInt(6, discount);
                pstmt.setString(7, imageUrl);

                int rowsInserted = pstmt.executeUpdate();
                response.sendRedirect(rowsInserted > 0 ? "AdminDashboard.jsp?success=Product added successfully" : "AddProduct.jsp?error=Failed to add product");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AddProduct.jsp?error=Database error: " + e.getMessage());
        }
    }

    private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try (Connection conn = DatabaseConnection.getConnection()) {
            int id = Integer.parseInt(request.getParameter("id"));

            String imagePath = null;
            try (PreparedStatement stmt = conn.prepareStatement("SELECT image_url FROM products WHERE id=?")) {
                stmt.setInt(1, id);
                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        imagePath = getServletContext().getRealPath("/") + rs.getString("image_url");
                    }
                }
            }

            try (PreparedStatement pstmt = conn.prepareStatement("DELETE FROM products WHERE id=?")) {
                pstmt.setInt(1, id);
                int deleted = pstmt.executeUpdate();

                if (deleted > 0 && imagePath != null) {
                    File imageFile = new File(imagePath);
                    if (imageFile.exists()) {
                        imageFile.delete();
                    }
                    response.sendRedirect("AdminDashboard.jsp?success=Product deleted successfully");
                } else {
                    response.sendRedirect("AdminDashboard.jsp?error=Delete failed");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminDashboard.jsp?error=Database error: " + e.getMessage());
        }
    }
}
