package com.smartshop.util;

import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class EmailUtil {

    private static final String host;
    private static final String port;
    private static final String username;
    private static final String password;
    private static final String from;

    static {
        try {
            Properties cfg = new Properties();
            InputStream is = EmailUtil.class.getClassLoader()
                    .getResourceAsStream("config.properties");
            if (is == null) {
                throw new RuntimeException("Không tìm thấy config.properties trong classpath");
            }
            cfg.load(is);

            host     = cfg.getProperty("mail.host");
            port     = cfg.getProperty("mail.port");
            username = cfg.getProperty("mail.username");
            password = cfg.getProperty("mail.password");
            from     = cfg.getProperty("mail.from");

        } catch (IOException e) {
            throw new RuntimeException("Lỗi đọc cấu hình email: " + e.getMessage(), e);
        }
    }

    private static Session createSession() {
        Properties smtpProps = new Properties();
        smtpProps.put("mail.smtp.host", host);
        smtpProps.put("mail.smtp.port", port);
        smtpProps.put("mail.smtp.auth", "true");
        smtpProps.put("mail.smtp.starttls.enable", "true");

        return Session.getInstance(smtpProps, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(username, password);
            }
        });
    }

    public static void sendEmail(String toEmail, String subject, String body) throws MessagingException {
        Session session = createSession();

        Message msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(from));
        msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
        msg.setSubject(subject);
        msg.setContent(body, "text/html; charset=UTF-8");

        Transport.send(msg);
    }
}
