package com.smartshop.entity;
// ĐÃ ĐỌC
import lombok.*;

import javax.persistence.*;

/**
 * Entity ánh xạ bảng `product_image` — ảnh của sản phẩm.
 * Một sản phẩm có thể có nhiều ảnh, chỉ một ảnh là ảnh chính (is_main = 1).
 */
@Entity
@Table(name = "product_images")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString(exclude = {"product"})
public class ProductImage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_id", nullable = false)
    private Product product;

    @Column(name = "image_url", nullable = false, length = 500)
    private String imageUrl;

    /** 1: ảnh đại diện chính của sản phẩm */
    @Column(name = "is_main", nullable = false, columnDefinition = "TINYINT")
    private boolean isMain;
}
