package com.smartshop.dao.interfaces;

import com.smartshop.entity.Review;
import java.util.List;
import java.util.Optional;

public interface ReviewDAO {

    /** Lấy danh sách đánh giá của sản phẩm (kèm user) */
    List<Review> findByProductId(Long productId);

    /** Điểm trung bình đánh giá, trả về 0.0 nếu chưa có review */
    double getAvgRating(Long productId);

    /** Tổng số đánh giá */
    long countByProductId(Long productId);

    /**
     * Kiểm tra đơn hàng đã đánh giá sản phẩm này chưa.
     * UNIQUE là (order_id, product_id) — không phải (user_id, product_id).
     */
    boolean hasReviewed(Long orderId, Long productId);

    /** Lưu review mới */
    Review save(Review review);

    /** Cập nhật nội dung review, tự động set updated_at */
    void update(Review review);

    /** Tìm review theo đơn hàng và sản phẩm */
    Optional<Review> findByOrderAndProduct(Long orderId, Long productId);
}
