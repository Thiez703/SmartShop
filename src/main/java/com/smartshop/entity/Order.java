package com.smartshop.entity;
// ĐÃ ĐỌC
import lombok.*;

import javax.persistence.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

/**
 * Entity ánh xạ bảng `orders` — đơn hàng.
 * Tên bảng là "orders" vì ORDER là từ khóa SQL.
 * Tên class Java là Order cho ngữ nghĩa rõ ràng.
 */
@Entity
@Table(name = "orders")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString(exclude = {"user", "address", "orderDetails"})
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "address_id")
    private Address address;

    /** Tổng tiền VND (nguyên, INT UNSIGNED) */
    @Column(name = "total_price")
    private long totalPrice;

    /**
     * Trạng thái đơn hàng — dùng EnumType.STRING để lưu đúng tên enum vào cột ENUM của MySQL.
     */
    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false, columnDefinition = "ENUM('PENDING','CONFIRMED','SHIPPING','DELIVERED','CANCELLED')")
    private OrderStatus status;

    @Column(name = "cancel_reason", columnDefinition = "TEXT")
    private String cancelReason;

    /** Khách hàng đã xác nhận nhận hàng (sau khi shop chuyển sang DELIVERED) */
    @Column(name = "customer_confirmed", nullable = false)
    @Builder.Default
    private boolean customerConfirmed = false;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    // ==================== Quan hệ ====================

    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<OrderDetail> orderDetails;

    @PrePersist
    protected void onCreate() {
        if (createdAt == null) {
            createdAt = LocalDateTime.now();
        }
        if (status == null) {
            status = OrderStatus.PENDING;
        }
    }

    // Reusable formatter for displaying createdAt in "dd/MM/yyyy" format
    private static final DateTimeFormatter SHORT_DATE_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy");

     public String getFormattedCreatedAt() {
        return createdAt == null ? "" : createdAt.format(SHORT_DATE_FORMATTER);
     }
}
