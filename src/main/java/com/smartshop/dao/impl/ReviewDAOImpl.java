package com.smartshop.dao.impl;

import com.smartshop.dao.interfaces.ReviewDAO;
import com.smartshop.entity.Order;
import com.smartshop.entity.Product;
import com.smartshop.entity.Review;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public class ReviewDAOImpl implements ReviewDAO {

    @Override
    public List<Review> findByProductId(Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT r FROM Review r JOIN FETCH r.user WHERE r.product.id = :pid ORDER BY r.createdAt DESC",
                    Review.class)
                    .setParameter("pid", productId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public double getAvgRating(Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Double avg = em.createQuery(
                    "SELECT AVG(CAST(r.rating AS double)) FROM Review r WHERE r.product.id = :pid",
                    Double.class)
                    .setParameter("pid", productId)
                    .getSingleResult();
            return avg != null ? avg : 0.0;
        } finally {
            em.close();
        }
    }

    @Override
    public long countByProductId(Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT COUNT(r) FROM Review r WHERE r.product.id = :pid",
                    Long.class)
                    .setParameter("pid", productId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    @Override
    public boolean hasReviewed(Long orderId, Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = em.createQuery(
                    "SELECT COUNT(r) FROM Review r WHERE r.order.id = :oid AND r.product.id = :pid",
                    Long.class)
                    .setParameter("oid", orderId)
                    .setParameter("pid", productId)
                    .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }

    @Override
    public Review save(Review review) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            review.setOrder(em.getReference(Order.class, review.getOrder().getId()));
            if (review.getUser() != null) {
                review.setUser(em.getReference(User.class, review.getUser().getId()));
            }
            if (review.getProduct() != null) {
                review.setProduct(em.getReference(Product.class, review.getProduct().getId()));
            }
            em.persist(review);
            em.getTransaction().commit();
            return review;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public void update(Review review) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "UPDATE Review r SET r.rating = :rating, r.comment = :comment, r.updatedAt = :now " +
                    "WHERE r.id = :id")
                    .setParameter("rating", review.getRating())
                    .setParameter("comment", review.getComment())
                    .setParameter("now", LocalDateTime.now())
                    .setParameter("id", review.getId())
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
    public Optional<Review> findByOrderAndProduct(Long orderId, Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Review> result = em.createQuery(
                    "SELECT r FROM Review r WHERE r.order.id = :oid AND r.product.id = :pid",
                    Review.class)
                    .setParameter("oid", orderId)
                    .setParameter("pid", productId)
                    .getResultList();
            return result.stream().findFirst();
        } finally {
            em.close();
        }
    }
}
