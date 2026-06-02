package com.smartshop.dao.impl;

import com.smartshop.dao.interfaces.NotificationDAO;
import com.smartshop.entity.Notification;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;

public class NotificationDAOImpl implements NotificationDAO {

    @Override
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

    @Override
    public List<Notification> findByUserId(Long userId, int limit) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT n FROM Notification n WHERE n.user.id = :uid ORDER BY n.createdAt DESC",
                    Notification.class)
                    .setParameter("uid", userId)
                    .setMaxResults(limit)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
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

    @Override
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

    @Override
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
