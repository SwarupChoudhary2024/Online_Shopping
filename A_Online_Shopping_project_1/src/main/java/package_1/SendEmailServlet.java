package package_1;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

@WebServlet("/SendEmailServlet")
public class SendEmailServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String recipientEmail = request.getParameter("email");
        String orderDetails = request.getParameter("orderDetails");

        if (recipientEmail == null || recipientEmail.trim().isEmpty() || orderDetails == null || orderDetails.trim().isEmpty()) {
            response.getWriter().write("Error: Email or order details are missing.");
            return;
        }

        String senderEmail = "swarupchoudhary9131@gmail.com"; 
        String senderPassword = "edex qjzp irfh vjan";
        String subject = "Your Order Receipt";

        
        String emailBody = "<h2>Thank you for order!</h2>"
                + "<p>Here is your order receipt:</p>"
                + orderDetails
                + "<p>We appreciate your business!</p>";

        
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

       
        try {
            Session session = Session.getInstance(props, new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(senderEmail, senderPassword);
                }
            });

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(senderEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
            message.setSubject(subject);
            message.setContent(emailBody, "text/html");

            Transport.send(message);
            response.getWriter().write("Receipt sent successfully to " + recipientEmail);
        } catch (MessagingException e) {
            e.printStackTrace();
            response.getWriter().write("Error sending email: " + e.getMessage());
        }
    }
}
