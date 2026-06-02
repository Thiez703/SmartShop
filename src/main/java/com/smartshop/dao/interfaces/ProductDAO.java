package com.smartshop.dao.interfaces;

import com.smartshop.entity.Product;
import com.smartshop.entity.ProductImage;

import java.util.List;
import java.util.Optional;

public interface ProductDAO {

    /** Lấy danh sách sản phẩm có lọc + phân trang (có keyword tìm kiếm) */
    List<Product> findFiltered(Long categoryId, Long minPrice, Long maxPrice,
                               Integer minRating, String sortBy, String keyword,
                               int page, int pageSize);

    /** Backward-compatible — không truyền keyword (dùng cho customer pages) */
    default List<Product> findFiltered(Long categoryId, Long minPrice, Long maxPrice,
                                       Integer minRating, String sortBy, int page, int pageSize) {
        return findFiltered(categoryId, minPrice, maxPrice, minRating, sortBy, null, page, pageSize);
    }

    /** Đếm tổng sản phẩm theo điều kiện lọc (dùng cho phân trang) */
    long countFiltered(Long categoryId, Long minPrice, Long maxPrice, Integer minRating, String keyword);

    /** Backward-compatible overload — không cần keyword */
    default long countFiltered(Long categoryId, Long minPrice, Long maxPrice, Integer minRating) {
        return countFiltered(categoryId, minPrice, maxPrice, minRating, null);
    }

    /** Lấy chi tiết sản phẩm kèm images và category */
    Optional<Product> findByIdWithDetails(Long id);

    /** Lấy sản phẩm liên quan (cùng danh mục, trừ sản phẩm hiện tại) */
    List<Product> findRelated(Long categoryId, Long excludeId, int limit);

    // ── Admin CRUD ──────────────────────────────────────────────────

    Product findById(long id);
    void save(Product product);
    void update(Product product);
    void deactivate(long id);
    boolean hasOrders(long productId);
    void restoreStock(long productId, int quantity);

    // ── ProductImage ────────────────────────────────────────────────

    void saveImage(ProductImage image);
    void deleteImage(long imageId);
    ProductImage findImageById(long imageId);
    List<ProductImage> findImagesByProductId(long productId);

    // ── Dashboard Methods ───────────────────────────────────────────

    long countAll();

    List<Product> findTopSelling(int limit);
}
