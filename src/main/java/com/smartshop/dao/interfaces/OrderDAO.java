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

    /** Lưu đơn hàng mới (cascade → OrderDetail) */
    Order save(Order order);
}
