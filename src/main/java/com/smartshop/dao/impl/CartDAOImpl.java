package com.smartshop.dao.impl;

import com.smartshop.dao.interfaces.CartDAO;
import com.smartshop.entity.Cart;
import com.smartshop.entity.CartItem;
import com.smartshop.entity.Product;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;

public class CartDAOImpl implements CartDAO {

    @Override
    public List<CartItem> findCartItemsByUserId(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long cartId = em.createQuery(
                    "SELECT c.id FROM Cart c WHERE c.user.id = :uid", Long.class)
                    .setParameter("uid", userId)
                    .getResultStream().findFirst().orElse(null);

            if (cartId == null) return Collections.emptyList();

            return em.createQuery(
                    "SELECT DISTINCT ci FROM CartItem ci " +
                    "JOIN FETCH ci.product p " +
                    "LEFT JOIN FETCH p.images " +
                    "WHERE ci.cart.id = :cid",
                    CartItem.class)
                    .setParameter("cid", cartId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public void addItem(Long userId, Long productId, int quantity) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            // Tìm hoặc tạo Cart
            Long cartId = em.createQuery(
                    "SELECT c.id FROM Cart c WHERE c.user.id = :uid", Long.class)
                    .setParameter("uid", userId)
                    .getResultStream().findFirst().orElse(null);

            if (cartId == null) {
                Cart cart = new Cart();
                cart.setUser(em.getReference(User.class, userId));
                cart.setCreatedAt(LocalDateTime.now());
                em.persist(cart);
                em.flush();
                cartId = cart.getId();
            }

            // Kiểm tra item đã tồn tại chưa
            List<CartItem> existing = em.createQuery(
                    "SELECT ci FROM CartItem ci WHERE ci.cart.id = :cid AND ci.product.id = :pid",
                    CartItem.class)
                    .setParameter("cid", cartId)
                    .setParameter("pid", productId)
                    .getResultList();

            if (!existing.isEmpty()) {
                CartItem ci = existing.get(0);
                ci.setQuantity(ci.getQuantity() + quantity);
            } else {
                CartItem ci = new CartItem();
                ci.setCart(em.getReference(Cart.class, cartId));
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

    @Override
    public void updateQuantity(Long cartItemId, Long userId, int quantity) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "UPDATE CartItem ci SET ci.quantity = :qty " +
                    "WHERE ci.id = :id AND ci.cart.id = " +
                    "(SELECT c.id FROM Cart c WHERE c.user.id = :uid)")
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

    @Override
    public void removeItem(Long cartItemId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "DELETE FROM CartItem ci WHERE ci.id = :id AND ci.cart.id = " +
                    "(SELECT c.id FROM Cart c WHERE c.user.id = :uid)")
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

    @Override
    public void clearByUserId(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "DELETE FROM CartItem ci WHERE ci.cart.id = " +
                    "(SELECT c.id FROM Cart c WHERE c.user.id = :uid)")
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
