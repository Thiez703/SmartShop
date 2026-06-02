package com.smartshop.dao.interfaces;

import com.smartshop.entity.CartItem;
import java.util.List;

public interface CartDAO {

    /** Lấy danh sách CartItem của user (đã fetch Product + Images) */
    List<CartItem> findCartItemsByUserId(Long userId);

    /** Thêm sản phẩm vào giỏ; nếu đã có thì tăng số lượng */
    void addItem(Long userId, Long productId, int quantity);

    /** Cập nhật số lượng một CartItem */
    void updateQuantity(Long cartItemId, Long userId, int quantity);

    /** Xóa một CartItem */
    void removeItem(Long cartItemId, Long userId);

    /** Xóa toàn bộ sản phẩm trong giỏ sau khi đặt hàng thành công */
    void clearByUserId(Long userId);

    /** Đếm số loại sản phẩm trong giỏ (dùng cho badge navbar) */
    int countItems(Long userId);
}
