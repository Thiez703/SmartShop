package com.smartshop.dao.interfaces;

import com.smartshop.entity.Review;
import java.util.List;

public interface ReviewDAO {

    /** Lấy danh sách đánh giá của sản phẩm (kèm user) */
    List<Review> findByProductId(Long productId);

    /** Điểm trung bình đánh giá, trả về 0.0 nếu chưa có review */
    double getAvgRating(Long productId);

    /** Tổng số đánh giá */
    long countByProductId(Long productId);
}
