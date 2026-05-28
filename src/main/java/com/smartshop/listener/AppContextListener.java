package com.smartshop.listener;

import com.smartshop.util.JPAUtil;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.sql.Driver;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Enumeration;

/**
 * Dọn dẹp tài nguyên khi ứng dụng shutdown:
 * - Đóng EntityManagerFactory (HikariCP pool)
 * - Hủy đăng ký JDBC driver để tránh memory leak
 */
@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // JPAUtil tự khởi tạo qua static block — không cần làm gì thêm
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // 1. Đóng Hibernate EntityManagerFactory + HikariCP pool
        JPAUtil.shutdown();

        // 2. Hủy đăng ký tất cả JDBC driver do webapp này load
        Enumeration<Driver> drivers = DriverManager.getDrivers();
        while (drivers.hasMoreElements()) {
            Driver driver = drivers.nextElement();
            try {
                DriverManager.deregisterDriver(driver);
            } catch (SQLException e) {
                // Bỏ qua — driver khác có thể đã được hủy trước
            }
        }
    }
}
