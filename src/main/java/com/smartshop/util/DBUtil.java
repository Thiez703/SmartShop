package com.smartshop.util;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Properties;

/**
 * Tiện ích kết nối JDBC thông qua HikariCP Connection Pool.
 * Cấu hình được đọc từ file resources/config.properties.
 * Sử dụng: Connection conn = DBUtil.getConnection();
 */
public class DBUtil {

    private static final HikariDataSource dataSource;

    // Khởi tạo connection pool khi class được load lần đầu
    static {
        try {
            Properties props = new Properties();
            // Đọc config.properties từ classpath (src/main/resources)
            InputStream inputStream = DBUtil.class.getClassLoader()
                    .getResourceAsStream("config.properties");
            if (inputStream == null) {
                throw new RuntimeException("Không tìm thấy file config.properties trong classpath");
            }
            props.load(inputStream);

            HikariConfig config = new HikariConfig();
            config.setJdbcUrl(props.getProperty("db.url"));
            config.setUsername(props.getProperty("db.username"));
            config.setPassword(props.getProperty("db.password"));
            config.setDriverClassName(props.getProperty("db.driverClassName"));

            // Cấu hình pool theo yêu cầu Sprint 1
            config.setMaximumPoolSize(10);
            config.setMinimumIdle(5);
            config.setConnectionTimeout(30000);   // 30 giây

            // Cấu hình bổ sung để tối ưu hiệu suất
            config.setIdleTimeout(600000);         // 10 phút
            config.setMaxLifetime(1800000);        // 30 phút
            config.setPoolName("SmartShopPool");

            dataSource = new HikariDataSource(config);

        } catch (IOException e) {
            throw new RuntimeException("Lỗi khi đọc file config.properties: " + e.getMessage(), e);
        }
    }

    /**
     * Lấy một Connection từ connection pool.
     * Sau khi dùng xong phải gọi connection.close() để trả về pool.
     *
     * @return Connection kết nối tới database
     * @throws SQLException nếu không lấy được kết nối
     */
    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }

    /**
     * Đóng DataSource — gọi khi ứng dụng shutdown.
     * Thường được gọi trong ServletContextListener.
     */
    public static void shutdown() {
        if (dataSource != null && !dataSource.isClosed()) {
            dataSource.close();
        }
    }
}
