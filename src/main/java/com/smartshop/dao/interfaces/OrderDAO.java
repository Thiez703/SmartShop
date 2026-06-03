package com.smartshop.dao.interfaces;

import com.smartshop.entity.Order;
import com.smartshop.entity.OrderStatus;

import java.util.List;
import java.util.Optional;

public interface OrderDAO {

    /** Lấy danh sách đơn hàng của user, lọc theo trạng thái (null = tất cả), có phân trang */
    List<Order> findByUserId(Long userId, OrderStatus status, int page, int pageSize);

    /** Đếm tổng đơn hàng theo user + trạng thái */
    long countByUserId(Long userId, OrderStatus status);

    /** Lấy chi tiết đơn hàng — xác minh thuộc về đúng user */
    Optional<Order> findByIdForUser(Long orderId, Long userId);

    /** Lưu đơn hàng mới (cascade → OrderDetail), xóa toàn bộ cart (fallback) */
    Order save(Order order);

    /** Lưu đơn hàng mới, chỉ xóa các CartItem đã mua theo danh sách id */
    Order save(Order order, List<Long> selectedCartItemIds);

    // ── Admin Methods ───────────────────────────────────────────────

    List<Order> findAll(OrderStatus status, int page, int pageSize);

    List<Order> findAll(OrderStatus status, String keyword, int page, int pageSize);

    long countAll(OrderStatus status);

    long countAll(OrderStatus status, String keyword);

    Optional<Order> findById(Long id);

    void updateStatus(Long id, OrderStatus status);

    void updateStatus(Long id, OrderStatus status, String cancelReason);

    long getTotalRevenue();

    long getMonthlyRevenue();
}
