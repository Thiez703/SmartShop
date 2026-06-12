package com.smartshop.entity;
// ĐÃ ĐỌC
/**
 * Trạng thái đơn hàng — ánh xạ với cột ENUM trong bảng orders.
 * PENDING    : Chờ xác nhận
 * CONFIRMED  : Đã xác nhận
 * SHIPPING   : Đang giao
 * DELIVERED  : Đã giao
 * CANCELLED  : Đã hủy
 */
public enum OrderStatus {
    PENDING,
    CONFIRMED,
    SHIPPING,
    DELIVERED,
    CANCELLED
}
