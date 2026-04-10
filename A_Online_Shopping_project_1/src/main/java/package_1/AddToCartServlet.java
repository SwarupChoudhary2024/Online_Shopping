package package_1;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import package_2.CartItem;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
        
            System.out.println("AddToCartServlet: POST request received");

    
            String productIdStr = request.getParameter("productId");
            String productName = request.getParameter("productName");
            String priceStr = request.getParameter("price");

       
            if (productIdStr == null || priceStr == null || productName == null) {
                System.err.println("Invalid product details received.");
                response.sendRedirect("userDashboard.jsp?error=Invalid product details");
                return;
            }

            int productId = Integer.parseInt(productIdStr);
            double price = Double.parseDouble(priceStr);

          
            System.out.println("Adding to cart: " + productName + " (ID: " + productId + ", Price: " + price + ")");

   
            HttpSession session = request.getSession();
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        
            if (cart == null) {
                cart = new ArrayList<>();
                session.setAttribute("cart", cart);
            }

       
            boolean productExists = false;
            for (CartItem item : cart) {
                if (item.getProductId() == productId) {
                    item.incrementQuantity();
                    productExists = true;
                    break;
                }
            }

            
            if (!productExists) {
                cart.add(new CartItem(productId, productName, price, 1));
            }

     
            System.out.println("Cart updated. Total items: " + cart.size());

            
            response.sendRedirect(request.getContextPath() + "/cart.jsp");

        } catch (NumberFormatException e) {

            System.err.println("Error parsing product details: " + e.getMessage());
            response.sendRedirect("userDashboard.jsp?error=Invalid product details");
        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("userDashboard.jsp?error=Something went wrong");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.getWriter().println("AddToCartServlet is running successfully!");
        System.out.println("AddToCartServlet: GET request received");
    }
}
