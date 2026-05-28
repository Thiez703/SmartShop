package com.smartshop.entity;

import lombok.*;

import javax.persistence.*;
import java.math.BigDecimal;

/**
 * Entity ánh xạ bảng `order_detail` — chi tiết sản phẩm trong đơn hàng.
 * Giá (price) được lưu lại tại thời điểm đặt hàng, tránh thay đổi khi giá sản phẩm cập nhật.
 */
@Entity
@Table(name = "order_details")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString(exclude = {"order", "product"})
public class OrderDetail {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "order_id", nullable = false)
    private Order order;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_id", nullable = false)
    private Product product;

    @Column(name = "quantity", nullable = false)
    private int quantity;

    /** Giá tại thời điểm đặt hàng — snapshot, không thay đổi theo giá sản phẩm */
    @Column(name = "price", nullable = false, precision = 15, scale = 2)
    private BigDecimal price;
}
