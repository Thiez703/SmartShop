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
            factory = Persistence.createEntityManagerFactory("SmartShopPU");

            Runtime.getRuntime().addShutdownHook(new Thread(() -> {
                if (factory != null && factory.isOpen()) {
                    factory.close();
                }
            }));
        } catch (Exception e) {
            throw new RuntimeException("Lỗi khởi tạo EntityManagerFactory: " + e.getMessage(), e);
        }
    }

    public static EntityManager getEntityManager() {
        return factory.createEntityManager();
    }

    public static void shutdown() {
        if (factory != null && factory.isOpen()) {
            factory.close();
        }
    }
}
