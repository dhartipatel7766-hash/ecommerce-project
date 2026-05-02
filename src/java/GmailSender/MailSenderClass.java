/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package GmailSender;
import java.util.*;
//import javax.mail.*;
import jakarta.mail.*;
import jakarta.mail.internet.*;

/**
 *
 * @author dhart
 */
public class MailSenderClass {
      @SuppressWarnings("empty-statement")
    public static boolean SendMail(String to, String Subject, String MailMessage, boolean isHtml, boolean debug) {
        String from = "dhartipatel7766@gmail.com";
        String username = "dhartipatel7766@gmail.com";
        String password = "jdqe vrrl wtvb dkws";
        String host = "smtp.gmail.com";
        Properties properties = new Properties();
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");
        properties.put("mail.smtp.host", host);
        properties.put("mail.smtp.port", "587");
        Session session = Session.getDefaultInstance(properties, new jakarta.mail.Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(username, password);
            }
        });
        try {

            MimeMessage message = new MimeMessage(session);
            message.setFrom(new InternetAddress(from));
            message.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
            message.setSubject(Subject);
//            message.setText(MailMessage);
//            Transport.send(message);
//            return true;
            if (isHtml) {
                message.setContent(MailMessage, "text/html; charset=UTF-8");
            } else {
                message.setText(MailMessage);
            }
            message.setContent(MailMessage, "text/html; charset=UTF-8");
            Transport.send(message);
            return true;
        } catch (MessagingException mex) {
            return false;
        }
    }

}
