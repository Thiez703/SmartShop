package com.smartshop.entity;
// ĐÃ ĐỌC
import lombok.*;

import javax.persistence.*;
import java.util.List;

/**
 * Entity ánh xạ bảng `category` — danh mục sản phẩm.
 */
@Entity
@Table(name = "categories")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString(exclude = {"products"})
public class Category {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "name", nullable = false, length = 100)
    private String name;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    /**
     * Trả về class Bootstrap Icon tương ứng với tên danh mục để đồng bộ giao diện.
     * @return String tên class CSS của icon (ví dụ: "bi-phone")
     */
    public String getIcon() {
        if (name == null) return "bi-tag";
        String n = name.toLowerCase();
        if (n.contains("điện thoại")) return "bi-phone";
        if (n.contains("laptop") || n.contains("máy tính")) return "bi-laptop";
        if (n.contains("thời trang") || n.contains("quần áo") || n.contains("giày")) return "bi-handbag";
        if (n.contains("nhà cửa") || n.contains("gia dụng") || n.contains("nội thất")) return "bi-house";
        if (n.contains("sách") || n.contains("văn phòng phẩm")) return "bi-book";
        if (n.contains("âm thanh") || n.contains("loa") || n.contains("tai nghe")) return "bi-headphones";
        if (n.contains("phụ kiện") || n.contains("linh kiện")) return "bi-cpu";
        return "bi-tag"; // Icon mặc định
    }

    // ==================== Quan hệ ====================

    @OneToMany(mappedBy = "category", fetch = FetchType.LAZY)
    private List<Product> products;
}
