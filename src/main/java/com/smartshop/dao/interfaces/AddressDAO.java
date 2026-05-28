package com.smartshop.dao.interfaces;

import com.smartshop.entity.Address;
import java.util.List;

public interface AddressDAO {

    /** Lấy danh sách địa chỉ của user, địa chỉ mặc định lên đầu */
    List<Address> findByUserId(Long userId);

    /** Lưu địa chỉ mới */
    Address save(Address address);

    /** Xóa địa chỉ (xác minh thuộc về đúng user) */
    void deleteById(Long addressId, Long userId);

    /** Đặt địa chỉ thành mặc định (bỏ mặc định các địa chỉ còn lại) */
    void setDefault(Long addressId, Long userId);
}
