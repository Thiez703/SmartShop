package com.smartshop.dao.interfaces;

import com.smartshop.entity.Product;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

public interface ProductDAO {

    /** Lấy danh sách sản phẩm có lọc + phân trang */
    List<Product> findFiltered(Long categoryId, BigDecimal minPrice, BigDecimal maxPrice,
                               Integer minRating, String sortBy, int page, int pageSize);

    /** Đếm tổng sản phẩm theo điều kiện lọc (dùng cho phân trang) */
    long countFiltered(Long categoryId, BigDecimal minPrice, BigDecimal maxPrice, Integer minRating);

    /** Lấy chi tiết sản phẩm kèm images và category */
    Optional<Product> findByIdWithDetails(Long id);

    /** Lấy sản phẩm liên quan (cùng danh mục, trừ sản phẩm hiện tại) */
    List<Product> findRelated(Long categoryId, Long excludeId, int limit);
}
