package com.smartshop.util;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

/**
 * Tiện ích quản lý EntityManagerFactory và EntityManager cho JPA.
 * Persistence Unit: SmartShopPU (định nghĩa trong persistence.xml)
 */
public class JPAUtil {

    private static final EntityManagerFactory factory;

    static {
        try {
            // Khởi tạo factory từ Persistence Unit name trong persistence.xml
            factory = Persistence.createEntityManagerFactory("SmartShopPU");
        } catch (Exception e) {
            throw new RuntimeException("Lỗi khởi tạo EntityManagerFactory: " + e.getMessage(), e);
        }
    }

    /**
     * Tạo một EntityManager mới.
     * Sau khi dùng xong phải gọi entityManager.close().
     */
    public static EntityManager getEntityManager() {
        return factory.createEntityManager();
    }

    /**
     * Đóng EntityManagerFactory khi ứng dụng shutdown.
     */
    public static void shutdown() {
        if (factory != null && factory.isOpen()) {
            factory.close();
        }
    }
}
