package com.smartshop.dao;
// ĐÃ ĐỌC
import com.smartshop.entity.Order;
import com.smartshop.entity.Product;
import com.smartshop.entity.Review;
import com.smartshop.entity.ReviewImage;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

public class ReviewDAO {

    //đã hiểu
    // có thể xảy ra lỗi trùng
    public List<Review> findByProductId(Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String jpql = "SELECT DISTINCT r FROM Review r JOIN FETCH r.user LEFT JOIN FETCH r.images " +
                    "WHERE r.product.id = :pid ORDER BY r.createdAt DESC";
            return em.createQuery(jpql, Review.class)
                    .setParameter("pid", productId)
                    .setHint("hibernate.query.passDistinctThrough", false) // cách giải quyết .setHint() để tránh lỗi khi dùng DISTINCT với JOIN FETCH
                    .getResultList();
        } finally {
            em.close();
        }
    }
// đã hiểu
    public double getAvgRating(Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String jpql= "SELECT AVG(CAST(r.rating AS double)) FROM Review r WHERE r.product.id = :pid";
            Double avg = em.createQuery(jpql, Double.class)
                    .setParameter("pid", productId)
                    .getSingleResult();
            return avg != null ? avg : 0.0;
        } finally {
            em.close();
        }
    }

    /**
     * Batch: trả về Map<productId, avgRating> cho danh sách sản phẩm, dùng 1 query tránh N+1.
     */
    public Map<Long, Double> getAvgRatingBatch(List<Long> productIds) {
        if (productIds == null || productIds.isEmpty()) return Collections.emptyMap();
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Object[]> rows = em.createQuery(
                    "SELECT r.product.id, AVG(CAST(r.rating AS double)) " +
                    "FROM Review r WHERE r.product.id IN :pids GROUP BY r.product.id",
                    Object[].class)
                    .setParameter("pids", productIds)
                    .getResultList();
            Map<Long, Double> map = new HashMap<>();
            for (Object[] row : rows) {
                map.put((Long) row[0], row[1] != null ? (Double) row[1] : 0.0);
            }
            return map;
        } finally {
            em.close();
        }
    }

    //Kiểm tra user đã đánh giá sản phẩm trong đơn hàng chưa, nếu đã đánh giá rồi thì không cho đánh giá nữa
    //đã hiểu
    public boolean hasReviewed(Long orderId, Long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
                                            //Tìm review nào vừa thuộc đơn hàng này VÀ thuộc sản phẩm này
            String jpql ="SELECT COUNT(r) FROM Review r WHERE r.order.id = :oid AND r.product.id = :pid";

            Long count = em.createQuery(jpql, Long.class)
                    .setParameter("oid", orderId)
                    .setParameter("pid", productId)
                    .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }

// đã hiểu nhuwng cần phải đoc lại

    public Review save(Review review) {
        EntityManager em = JPAUtil.getEntityManager();

        //Vì cần lấy đúng các id(khóa ngoại) nên phải lấy đối tượng tham chiếu từ DB thông qua em.getReference()
        // để tránh lỗi trùng khóa ngoại khi lưu review vào DB
        try {
            em.getTransaction().begin();

            // đọc từ trong ra ngoài mục đích cuối cùng là lưu order_id vào bảng reviews trong DB
            review.setOrder(em.getReference(Order.class, review.getOrder().getId()));

            if (review.getUser() != null)
                review.setUser(em.getReference(User.class, review.getUser().getId()));

            if (review.getProduct() != null)
                review.setProduct(em.getReference(Product.class, review.getProduct().getId()));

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

    //đã hiểu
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

    // đã hiểu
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

// dã hiểu
    public void delete(Long reviewId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Review review = em.createQuery(
                            "SELECT r FROM Review r WHERE r.id = :id AND r.user.id = :uid",
                            Review.class)
                    .setParameter("id", reviewId)
                    .setParameter("uid", userId)
                    .getSingleResult();
            em.remove(review); // ← tự động xóa ảnh theo!
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }


    //Tìm nhưng sản phẩm trong đơn hàng này đã được đánh giá rồi
    // Mục đích hàm này là ngăn user đánh giá 1 sản phẩm 2 lần
    // Dùng set vì id sản phẩm trong review có thể trùng
    // Đã hiểu
    public Set<Long> findReviewedProductIds(Long orderId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Long> ids = em.createQuery(
                    "SELECT r.product.id FROM Review r WHERE r.order.id = :oid",
                    Long.class)
                    .setParameter("oid", orderId)
                    .getResultList();
            return new HashSet<>(ids);
        } finally {
            em.close();
        }
    }


    //Tìm review của 1 sản phẩm cụ thể trong 1 đơn hàng cụ thể
    //Vì .getResultList(); trả về list nên phải co List<Review>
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
