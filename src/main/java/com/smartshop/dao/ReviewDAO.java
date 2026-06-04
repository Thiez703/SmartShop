package com.smartshop.dao;

import com.smartshop.entity.Order;
import com.smartshop.entity.Product;
import com.smartshop.entity.Review;
import com.smartshop.entity.ReviewImage;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public class ReviewDAO {

    public List<Review> findByProductId(Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT DISTINCT r FROM Review r JOIN FETCH r.user LEFT JOIN FETCH r.images " +
                    "WHERE r.product.id = :pid ORDER BY r.createdAt DESC",
                    Review.class)
                    .setParameter("pid", productId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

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

    public void saveImage(ReviewImage image) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(image);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void delete(Long reviewId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery("DELETE FROM ReviewImage ri WHERE ri.review.id = :rid")
                    .setParameter("rid", reviewId)
                    .executeUpdate();
            em.createQuery("DELETE FROM Review r WHERE r.id = :id AND r.user.id = :uid")
                    .setParameter("id", reviewId)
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

    public java.util.Set<Long> findReviewedProductIds(Long orderId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Long> ids = em.createQuery(
                    "SELECT r.product.id FROM Review r WHERE r.order.id = :oid",
                    Long.class)
                    .setParameter("oid", orderId)
                    .getResultList();
            return new java.util.HashSet<>(ids);
        } finally {
            em.close();
        }
    }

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
