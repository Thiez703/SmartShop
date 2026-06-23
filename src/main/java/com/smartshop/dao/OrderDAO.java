package com.smartshop.dao;

import com.smartshop.entity.*;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.util.*;
import java.util.stream.Collectors;

public class OrderDAO {

    // đã hiểu nhưng cần đọc lại
    //Lấy danh sách đơn hàng của user, có thể lọc theo trạng thái, có phân trang
    public List<Order> findByUserId(Long userId, OrderStatus status, int page, int pageSize) {
        EntityManager em = JPAUtil.getEntityManager();
        try {

            // ── BƯỚC 1: Xây câu WHERE động ─────────────────────
            String where = buildWhere(status);

            // ── BƯỚC 2: Lấy danh sách id theo phân trang ───────
            TypedQuery<Long> idQuery = em.createQuery(
                    "SELECT o.id FROM Order o " + where + 
                    " ORDER BY CASE WHEN o.status = com.smartshop.entity.OrderStatus.PENDING THEN 0 ELSE 1 END, o.createdAt DESC",
                    Long.class);
            idQuery.setParameter("uid", userId);
            if (status != null) idQuery.setParameter("status", status);

            idQuery.setFirstResult((page - 1) * pageSize);
            idQuery.setMaxResults(pageSize);
            List<Long> ids = idQuery.getResultList();

            // ── BƯỚC 3: Không có kết quả → trả về rỗng ─────────
            if (ids.isEmpty()) return Collections.emptyList();

            // ── BƯỚC 4: Lấy Order đầy đủ theo id ───────────────
            List<Order> orders = em.createQuery(
                            "SELECT DISTINCT o FROM Order o " +
                                    "LEFT JOIN FETCH o.address " +
                                    "LEFT JOIN FETCH o.orderDetails od " +
                                    "JOIN FETCH od.product " +
                                    "WHERE o.id IN :ids " +
                                    "ORDER BY o.createdAt DESC",
                            Order.class)
                    .setParameter("ids", ids)
                    .getResultList();

            // ── BƯỚC 5: Load ảnh cho từng sản phẩm ─────────────
            loadImagesForOrders(em, orders);

            return orders;

        } finally {
            em.close();
        }
    }

    //Đã hiểu
    //Đếm tổng số đơn hàng của user, có thể lọc theo trạng thái
    public long countByUserId(Long userId, OrderStatus status) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(status);
            TypedQuery<Long> q = em.createQuery("SELECT COUNT(o) FROM Order o " + where, Long.class);

            q.setParameter("uid", userId);
            if (status != null) q.setParameter("status", status);

            return q.getSingleResult();
        } finally {
            em.close();
        }
    }

    // đã hiểu
    //Tìm 1 đơn hàng cụ thể
    public Optional<Order> findByIdForUser(Long orderId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Order> result = em.createQuery(
                    "SELECT DISTINCT o FROM Order o " +
                    "LEFT JOIN FETCH o.address " +
                    "LEFT JOIN FETCH o.orderDetails od " +
                    "JOIN FETCH od.product " +
                    "WHERE o.id = :oid AND o.user.id = :uid", Order.class)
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

    // đã hiểu
    private String buildWhere(OrderStatus status) {
        String where = "WHERE o.user.id = :uid";
        if (status != null) where += " AND o.status = :status";
        return where;
    }

        // đã hiểu nhưng cần xem lại
    private void loadImagesForOrders(EntityManager em, List<Order> orders) {

        // ── BƯỚC 1: Lấy tất cả product_id từ các đơn hàng ──────
        Set<Long> productIds = orders.stream()
                .flatMap(o -> o.getOrderDetails().stream()) // Với mỗi o thì lấy od của nó
                .map(od -> od.getProduct().getId())          // lấy product_id
                .collect(Collectors.toSet());                // gom vào Set (không trùng)

        if (productIds.isEmpty()) return;

        List<ProductImage> images = em.createQuery(
                "SELECT pi FROM ProductImage pi WHERE pi.product.id IN :pids",
                ProductImage.class)
                .setParameter("pids", productIds)
                .getResultList();

        //  Nhóm ảnh theo productId
        Map<Long, List<ProductImage>> imagesByProductId = images.stream()
                .collect(Collectors.groupingBy(pi -> pi.getProduct().getId()));

        //Gắn ảnh vào đúng SP
        orders.stream()
                .flatMap(o -> o.getOrderDetails().stream())
                .forEach(od -> od.getProduct().setImages(
                        imagesByProductId.getOrDefault(od.getProduct().getId(), Collections.emptyList())
                        // getOrDefault tìm trong imagesByProductId xem có id nào trùng với od.getProduct().getId() không
                        // , nếu có thì trả về list ảnh đó, nếu không có thì trả về list rỗng
                ));
    }

    //
    public Order save(Order order) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            // ── BƯỚC 1: Gắn proxy User và Address ──────────────
            order.setUser(em.getReference(User.class, order.getUser().getId()));
            if (order.getAddress() != null) {
                order.setAddress(em.getReference(Address.class, order.getAddress().getId()));
            }

            // ── BƯỚC 2: Xử lý từng SP trong đơn hàng ──────────
            for (OrderDetail d : order.getOrderDetails()) {

                // Lấy SP từ DB để quản lý bởi EntityManager
                Product managed = em.find(Product.class, d.getProduct().getId());
                d.setProduct(managed);

                // Lưu snapshot tên SP tại thời điểm đặt hàng
                if (d.getProductName() == null || d.getProductName().isEmpty()) {
                    d.setProductName(managed.getName());
                }

                // Kiểm tra và trừ tồn kho
                if (managed.getStockQuantity() < d.getQuantity()) {
                    throw new IllegalStateException(
                        "Sản phẩm \"" + managed.getName() + "\" chỉ còn " + managed.getStockQuantity() + " sản phẩm trong kho!");
                }
                managed.setStockQuantity(managed.getStockQuantity() - d.getQuantity());
            }

            // ── BƯỚC 3: Lưu đơn hàng ───────────────────────────
            em.persist(order);

            // ── BƯỚC 4: Xóa giỏ hàng sau khi đặt ──────────────
            em.createQuery("DELETE FROM CartItem ci WHERE ci.user.id = :uid")
                    .setParameter("uid", order.getUser().getId())
                    .executeUpdate();

            em.getTransaction().commit();
            return order;

        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public Order save(Order order, List<Long> selectedCartItemIds) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            order.setUser(em.getReference(User.class, order.getUser().getId()));
            if (order.getAddress() != null) {
                order.setAddress(em.getReference(Address.class, order.getAddress().getId()));
            }
            //lập các sản phẩm
            for (OrderDetail d : order.getOrderDetails()) {
                Product managed = em.find(Product.class, d.getProduct().getId()); //lấy sp theo id
                d.setProduct(managed); // gán cái sp vừa tìm được vào product trong hóa đơn
                if (d.getProductName() == null || d.getProductName().isEmpty()) {// đảm bảo phải có tên
                    d.setProductName(managed.getName());
                }
                if (managed.getStockQuantity() < d.getQuantity()) {
                    throw new IllegalStateException(
                        "Sản phẩm \"" + managed.getName() + "\" chỉ còn " + managed.getStockQuantity() + " sản phẩm trong kho!");
                }
                managed.setStockQuantity(managed.getStockQuantity() - d.getQuantity());
            }
            em.persist(order);
            em.createQuery("DELETE FROM CartItem ci WHERE ci.id IN :ids")
              .setParameter("ids", selectedCartItemIds)
              .executeUpdate();
            em.getTransaction().commit();
            return order;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public List<Order> findAll(OrderStatus status, int page, int pageSize) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = status != null ? "WHERE o.status = :status" : "";
            TypedQuery<Long> idQuery = em.createQuery(
                    "SELECT o.id FROM Order o " + where + 
                    " ORDER BY CASE WHEN o.status = com.smartshop.entity.OrderStatus.PENDING THEN 0 ELSE 1 END, o.createdAt DESC", Long.class);
            if (status != null) idQuery.setParameter("status", status);
            idQuery.setFirstResult((page - 1) * pageSize);
            idQuery.setMaxResults(pageSize);
            List<Long> ids = idQuery.getResultList();

            if (ids.isEmpty()) return Collections.emptyList();

            List<Order> orders = em.createQuery(
                    "SELECT DISTINCT o FROM Order o " +
                    "LEFT JOIN FETCH o.user " +
                    "LEFT JOIN FETCH o.address " +
                    "LEFT JOIN FETCH o.orderDetails od " +
                    "JOIN FETCH od.product " +
                    "WHERE o.id IN :ids ORDER BY o.createdAt DESC",
                    Order.class)
                    .setParameter("ids", ids)
                    .getResultList();

            loadImagesForOrders(em, orders);
            return orders;
        } finally {
            em.close();
        }
    }

    public List<Order> findAll(OrderStatus status, String keyword, int page, int pageSize) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildAdminWhere(status, keyword);
            TypedQuery<Long> idQuery = em.createQuery(
                    "SELECT o.id FROM Order o LEFT JOIN o.user u " + where + 
                    " ORDER BY CASE WHEN o.status = com.smartshop.entity.OrderStatus.PENDING THEN 0 ELSE 1 END, o.createdAt DESC", Long.class);
            if (status != null) idQuery.setParameter("status", status);
            if (keyword != null && !keyword.isEmpty()) idQuery.setParameter("kw", "%" + keyword.toLowerCase() + "%");
            idQuery.setFirstResult((page - 1) * pageSize);
            idQuery.setMaxResults(pageSize);
            List<Long> ids = idQuery.getResultList();

            if (ids.isEmpty()) return Collections.emptyList();

            List<Order> orders = em.createQuery(
                    "SELECT DISTINCT o FROM Order o " +
                    "LEFT JOIN FETCH o.user " +
                    "LEFT JOIN FETCH o.address " +
                    "LEFT JOIN FETCH o.orderDetails od " +
                    "JOIN FETCH od.product " +
                    "WHERE o.id IN :ids ORDER BY o.createdAt DESC",
                    Order.class)
                    .setParameter("ids", ids)
                    .getResultList();

            loadImagesForOrders(em, orders);
            return orders;
        } finally {
            em.close();
        }
    }

    // Đã hiểu
    public long countAll(OrderStatus status) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = status != null ? "WHERE o.status = :status" : "";
            TypedQuery<Long> q = em.createQuery(
                    "SELECT COUNT(o) FROM Order o " + where, Long.class);
            if (status != null) q.setParameter("status", status);
            return q.getSingleResult();
        } finally {
            em.close();
        }
    }
    // Đã hiểu
    public long countAll(OrderStatus status, String keyword) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildAdminWhere(status, keyword);
            TypedQuery<Long> q = em.createQuery(
                    "SELECT COUNT(o) FROM Order o LEFT JOIN o.user u " + where, Long.class);
            if (status != null) q.setParameter("status", status);
            if (keyword != null && !keyword.isEmpty()) q.setParameter("kw", "%" + keyword.toLowerCase() + "%");
            return q.getSingleResult();
        } finally {
            em.close();
        }
    }

    // Đã hiểu
    private String buildAdminWhere(OrderStatus status, String keyword) {
        List<String> conditions = new ArrayList<>();
        if (status != null) conditions.add("o.status = :status");
        if (keyword != null && !keyword.isEmpty()) {
            conditions.add("(CAST(o.id AS string) LIKE :kw OR LOWER(u.fullname) LIKE :kw)");
        }
        return conditions.isEmpty() ? "" : "WHERE " + String.join(" AND ", conditions);
    }

    // Đã hiểu
    public Optional<Order> findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Order> result = em.createQuery(
                    "SELECT DISTINCT o FROM Order o " +
                    "LEFT JOIN FETCH o.user " +
                    "LEFT JOIN FETCH o.address " +
                    "LEFT JOIN FETCH o.orderDetails od " +
                    "JOIN FETCH od.product " +
                    "WHERE o.id = :oid",
                    Order.class)
                    .setParameter("oid", id)
                    .getResultList();

            if (result.isEmpty()) return Optional.empty();

            loadImagesForOrders(em, result);
            return Optional.of(result.get(0));
        } finally {
            em.close();
        }
    }

    // Đã hiểu nhưng cần coi lại
    public void updateStatus(Long id, OrderStatus status) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Order order = em.find(Order.class, id);
            if (order != null) {
                order.setStatus(status);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // đã hiểu nhưng cần coi lại
    public void updateStatus(Long id, OrderStatus status, String cancelReason) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Order order = em.find(Order.class, id);
            if (order != null) {
                order.setStatus(status);
                order.setCancelReason(cancelReason);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void confirmReceived(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Order order = em.find(Order.class, id);
            if (order != null) {
                order.setCustomerConfirmed(true);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public Optional<OrderStatus> findStatusByIdAndUser(Long orderId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<OrderStatus> result = em.createQuery(
                    "SELECT o.status FROM Order o WHERE o.id = :oid AND o.user.id = :uid",
                    OrderStatus.class)
                    .setParameter("oid", orderId)
                    .setParameter("uid", userId)
                    .getResultList();
            return result.stream().findFirst();
        } finally {
            em.close();
        }
    }

    public List<Object[]> getRevenueDataByMonth(int year) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT MONTH(o.createdAt), COUNT(o), SUM(o.totalPrice) " +
                    "FROM Order o " +
                    "WHERE YEAR(o.createdAt) = :year AND o.status <> :cancelled " +
                    "GROUP BY MONTH(o.createdAt) " +
                    "ORDER BY MONTH(o.createdAt)",
                    Object[].class)
                    .setParameter("year", year)
                    .setParameter("cancelled", OrderStatus.CANCELLED)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public long getTotalRevenue() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long total = em.createQuery(
                    "SELECT SUM(o.totalPrice) FROM Order o WHERE o.status <> :cancelled", Long.class)
                    .setParameter("cancelled", OrderStatus.CANCELLED)
                    .getSingleResult();
            return total != null ? total : 0L;
        } finally {
            em.close();
        }
    }

    public long getMonthlyRevenue() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            java.time.LocalDateTime firstDayOfMonth = java.time.LocalDateTime.now()
                    .withDayOfMonth(1).withHour(0).withMinute(0).withSecond(0).withNano(0);

            Long total = em.createQuery(
                    "SELECT SUM(o.totalPrice) FROM Order o " +
                    "WHERE o.status <> :cancelled AND o.createdAt >= :startDate", Long.class)
                    .setParameter("cancelled", OrderStatus.CANCELLED)
                    .setParameter("startDate", firstDayOfMonth)
                    .getSingleResult();
            return total != null ? total : 0L;
        } finally {
            em.close();
        }
    }
}
