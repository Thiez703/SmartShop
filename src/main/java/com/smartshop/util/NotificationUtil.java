package com.smartshop.util;

import com.smartshop.dao.impl.NotificationDAOImpl;
import com.smartshop.dao.interfaces.NotificationDAO;
import com.smartshop.entity.Notification;
import com.smartshop.entity.User;

public class NotificationUtil {

    private static final NotificationDAO notifDAO = new NotificationDAOImpl();

    public static void send(User user, String type, String title, String message, String link) {
        try {
            Notification n = new Notification();
            n.setUser(user);
            n.setType(type);
            n.setTitle(title);
            n.setMessage(message);
            n.setLink(link);
            n.setRead(false);
            notifDAO.save(n);
        } catch (Exception e) {
            // Log lỗi nhưng không throw — notification không nên làm crash order flow
            e.printStackTrace();
        }
    }
}
