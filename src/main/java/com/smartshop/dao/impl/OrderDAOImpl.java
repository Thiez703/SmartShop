package com.smartshop.dao.impl;

import com.smartshop.dao.interfaces.OrderDAO;
import com.smartshop.entity.*;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.util.*;
import java.util.stream.Collectors;

public class OrderDAOImpl implements OrderDAO {

    @Override
    public List<Order> findByUserId(Long userId, OrderStatus status, int page, int pageSize) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(status);

            // Bước 1: lấy ID phân trang
            TypedQuery<Long> idQuery = em.createQuery(
                    "SELECT o.id FROM Order o " + where + " ORDER BY o.createdAt DESC", Long.class);
            idQuery.setParameter("uid", userId);
            if (status != null) idQuery.setParameter("status", status);
            idQuery.setFirstResult((page - 1) * pageSize);
            idQuery.setMaxResults(pageSize);
            List<Long> ids = idQuery.getResultList();

            if (ids.isEmpty()) return Collections.emptyList();

            // Bước 2: fetch orders + address + orderDetails + product
            List<Order> orders = em.createQuery(
                    "SELECT DISTINCT o FROM Order o " +
                    "LEFT JOIN FETCH o.address " +
                    "LEFT JOIN FETCH o.orderDetails od " +
                    "JOIN FETCH od.product " +
                    "WHERE o.id IN :ids ORDER BY o.createdAt DESC",
                    Order.class)
                    .setParameter("ids", ids)
                    .getResultList();

            // Bước 3: load ảnh sản phẩm theo batch để tránh MultipleBagFetchException
            loadImagesForOrders(em, orders);

            return orders;
        } finally {
            em.close();
        }
    }

    @Override
    public long countByUserId(Long userId, OrderStatus status) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(status);
            TypedQuery<Long> q = em.createQuery(
                    "SELECT COUNT(o) FROM Order o " + where, Long.class);
            q.setParameter("uid", userId);
            if (status != null) q.setParameter("status", status);
            return q.getSingleResult();
        } finally {
            em.close();
        }
    }

    @Override
    public Optional<Order> findByIdForUser(Long orderId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Order> result = em.createQuery(
                    "SELECT DISTINCT o FROM Order o " +
                    "LEFT JOIN FETCH o.address " +
                    "LEFT JOIN FETCH o.orderDetails od " +
                    "JOIN FETCH od.product " +
                    "WHERE o.id = :oid AND o.user.id = :uid",
                    Order.class)
                    .setParameter("oid", orderId)
                    .setParameter("uid", userId)
                    .getResultList();

            if (result.isEmpty()) return Optional.empty();

            loadImagesForOrders(em, result);
            return Optional.of(result.get(0));
        } finally {
            em.close();
        }
    }

    // ── Helpers ──────────────────────────────────────────────────────

    private String buildWhere(OrderStatus status) {
        String where = "WHERE o.user.id = :uid";
        if (status != null) where += " AND o.status = :status";
        return where;
    }

    /**
     * Load ảnh sản phẩm trong một batch query và gán vào Product.
     * Tránh MultipleBagFetchException khi JOIN FETCH nhiều collection lồng nhau.
     */
    private void loadImagesForOrders(EntityManager em, List<Order> orders) {
        Set<Long> productIds = orders.stream()
                .flatMap(o -> o.getOrderDetails().stream())
                .map(od -> od.getProduct().getId())
                .collect(Collectors.toSet());

        if (productIds.isEmpty()) return;

        List<ProductImage> images = em.createQuery(
                "SELECT pi FROM ProductImage pi WHERE pi.product.id IN :pids",
                ProductImage.class)
                .setParameter("pids", productIds)
                .getResultList();

        Map<Long, List<ProductImage>> imagesByProductId = images.stream()
                .collect(Collectors.groupingBy(pi -> pi.getProduct().getId()));

        orders.stream()
                .flatMap(o -> o.getOrderDetails().stream())
                .forEach(od -> od.getProduct().setImages(
                        imagesByProductId.getOrDefault(od.getProduct().getId(), Collections.emptyList())
                ));
    }

    @Override
    public Order save(Order order) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            // Thay thế detached entities bằng managed references
            order.setUser(em.getReference(User.class, order.getUser().getId()));
            if (order.getAddress() != null) {
                order.setAddress(em.getReference(Address.class, order.getAddress().getId()));
            }
            for (OrderDetail d : order.getOrderDetails()) {
                Product managed = em.find(Product.class, d.getProduct().getId());
                d.setProduct(managed);
                // Đảm bảo productName luôn là snapshot tại thời điểm đặt hàng
                if (d.getProductName() == null || d.getProductName().isEmpty()) {
                    d.setProductName(managed.getName());
                }
            }
            em.persist(order); // cascade ALL → tự persist OrderDetail
            em.getTransaction().commit();
            return order;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
