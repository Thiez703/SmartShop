package com.smartshop.dao;
// ĐÃ ĐỌC
import com.smartshop.entity.CartItem;
import com.smartshop.entity.Product;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;

public class CartDAO {
    // đã hiểu nhưng cần coi lại
    //Lấy tất cả sản phẩm trong giỏ hàng của user, kèm theo thông tin sản phẩm, danh mục và ảnh
    public List<CartItem> findCartItemsByUserId(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {               /* Lấy tất cả cartitem của user*/ /*Lấy info của sản phẩm kèm theo*/ /*lấy doanhmuc*/
            String jpql = "SELECT DISTINCT ci FROM CartItem ci JOIN FETCH ci.product p LEFT JOIN FETCH p.category " +
                    "LEFT JOIN FETCH p.images WHERE ci.user.id = :uid ORDER BY ci.id DESC";
                        /* lấy ảnh*/                 /*Tim theo iduser*/
            return em.createQuery(jpql, CartItem.class)
                    .setHint("hibernate.query.passDistinctThrough", false)
                    /*DISTINCT  → nói với Hibernate: "hãy gộp object trùng!"
                    hint=false → nói với Hibernate: "gộp ở Java, không phải SQL!"*/
                    .setParameter("uid", userId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // đã hiểu nhưng cần coi lại
    public void addItem(Long userId, Long productId, int quantity) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            List<CartItem> existing = em.createQuery(
                            "SELECT ci FROM CartItem ci WHERE ci.user.id = :uid AND ci.product.id = :pid",
                            CartItem.class)
                    .setParameter("uid", userId)
                    .setParameter("pid", productId)
                    .getResultList();

            if (!existing.isEmpty()) {
                // Đã có → cộng thêm số lượng
                CartItem ci = existing.get(0); // vì list nên phải lấy ra bằng index
                ci.setQuantity(ci.getQuantity() + quantity);
            } else {
                // Chưa có → tạo mới
                CartItem ci = new CartItem();
                ci.setUser(em.getReference(User.class, userId)); //tạo proxy User để lưu khóa ngoại user_id
                ci.setProduct(em.getReference(Product.class, productId));
                ci.setQuantity(quantity);
                em.persist(ci);
            }

            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public void updateQuantity(Long cartItemId, Long userId, int quantity) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "UPDATE CartItem ci SET ci.quantity = :qty " +
                    "WHERE ci.id = :id AND ci.user.id = :uid")
                    .setParameter("qty", quantity)
                    .setParameter("id", cartItemId)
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


    //dđã hiểu
    public void removeItem(Long cartItemId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "DELETE FROM CartItem ci WHERE ci.id = :id AND ci.user.id = :uid")
                    .setParameter("id", cartItemId)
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

    // đã hiểu
    public int countItems(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = em.createQuery(
                    "SELECT COUNT(ci) FROM CartItem ci WHERE ci.user.id = :uid",
                    Long.class)
                    .setParameter("uid", userId)
                    .getSingleResult();
            return count.intValue();
        } finally {
            em.close();
        }
    }
}
