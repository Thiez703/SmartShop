package com.smartshop.entity;
// ĐÃ ĐỌC
import lombok.*;

import javax.persistence.*;
import java.util.List;

/**
 * Entity ánh xạ bảng `address` — địa chỉ giao hàng của người dùng.
 * Một user có thể có nhiều địa chỉ, chỉ một địa chỉ là mặc định (is_default = 1).
 */
@Entity
@Table(name = "addresses")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString(exclude = {"user", "orders"})
public class Address {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(name = "fullname", length = 100)
    private String fullname;

    @Column(name = "phone", length = 20)
    private String phone;

    @Column(name = "province", length = 100)
    private String province;

    @Column(name = "district", length = 100)
    private String district;

    @Column(name = "detail", columnDefinition = "TEXT")
    private String detail;

    /** 1: địa chỉ mặc định */
    @Column(name = "is_default", nullable = false, columnDefinition = "TINYINT")
    private boolean isDefault;

    // ==================== Quan hệ ====================

    @OneToMany(mappedBy = "address", fetch = FetchType.LAZY)
    private List<Order> orders;
}
