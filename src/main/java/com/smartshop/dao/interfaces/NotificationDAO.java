package com.smartshop.dao.interfaces;

import com.smartshop.entity.Notification;
import java.util.List;

public interface NotificationDAO {
    void save(Notification notification);
    List<Notification> findByUserId(Long userId, int limit);
    int countUnread(Long userId);
    void markAsRead(Long notificationId);
    void markAllAsRead(Long userId);
}
