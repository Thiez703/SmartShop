package com.smartshop.entity;

import lombok.*;

import javax.persistence.*;

/**
 * Entity ánh xạ bảng `order_details` — chi tiết sản phẩm trong đơn hàng.
 * Giá (price) và tên sản phẩm (productName) được lưu snapshot tại thời điểm đặt hàng.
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

    /** Snapshot tên sản phẩm tại thời điểm đặt hàng */
    @Column(name = "product_name", nullable = false, length = 255)
    private String productName;

    @Column(name = "quantity", nullable = false)
    private int quantity;

    /** Giá tại thời điểm đặt hàng (INT UNSIGNED, VND) — snapshot */
    @Column(name = "price", nullable = false)
    private long price;
}
