package com.smartshop.dao.impl;

import com.smartshop.dao.interfaces.ReviewDAO;
import com.smartshop.entity.Review;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;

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
}
