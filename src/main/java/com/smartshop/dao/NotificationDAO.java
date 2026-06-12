package com.smartshop.dao;
// ĐÃ ĐỌC
import com.smartshop.entity.Notification;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;

public class NotificationDAO {

    // đã hiểu
    public void save(Notification notification) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(notification);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

// đã hiểu
    public List<Notification> findByUserId(Long userId, int limit) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT n FROM Notification n WHERE n.user.id = :uid ORDER BY n.createdAt DESC",
                    Notification.class)
                    .setParameter("uid", userId)
                    .setMaxResults(limit) // giới hạn số lượng thông báo được hiển thị
                    .getResultList();
        } finally {
            em.close();
        }
    }

        // hàm đếm số lượng thông báo chưa đọc của user
    // đã hiểu
    public int countUnread(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = em.createQuery(
                    "SELECT COUNT(n) FROM Notification n WHERE n.user.id = :uid AND n.isRead = false",
                    Long.class)
                    .setParameter("uid", userId)
                    .getSingleResult();
            return count.intValue();
        } finally {
            em.close();
        }
    }

    // Hàm đánh dấu là đã đọc (1 thông báo)
    public void markAsRead(Long notificationId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "UPDATE Notification n SET n.isRead = true WHERE n.id = :id")
                    .setParameter("id", notificationId)
                    .executeUpdate();
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // Hàm đánh dấu là đã đọc (tất cả thông báo) - dùng khi user click "Đánh dấu tất cả là đã đọc"
    public void markAllAsRead(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "UPDATE Notification n SET n.isRead = true WHERE n.user.id = :uid AND n.isRead = false")
                    .setParameter("uid", userId)
                    .executeUpdate();
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
