-- ============================================================
-- SmartShop — Database Schema
-- Tạo theo thứ tự để tránh lỗi Foreign Key constraint
-- ============================================================

CREATE DATABASE IF NOT EXISTS smartshop
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE smartshop;

-- ============================================================
-- 1. Bảng USER — Tài khoản người dùng
-- ============================================================
CREATE TABLE IF NOT EXISTS `user` (
    id          BIGINT          NOT NULL AUTO_INCREMENT,
    username    VARCHAR(50)     NOT NULL,
    password    VARCHAR(255)    NOT NULL,
    fullname    VARCHAR(100),
    email       VARCHAR(100)    NOT NULL,
    is_admin    TINYINT         NOT NULL DEFAULT 0   COMMENT '0: khách hàng, 1: quản trị viên',
    active      TINYINT         NOT NULL DEFAULT 1   COMMENT '0: bị khóa, 1: hoạt động',
    created_at  DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_user_username (username),
    UNIQUE KEY uq_user_email    (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 2. Bảng ADDRESS — Địa chỉ giao hàng của người dùng
-- ============================================================
CREATE TABLE IF NOT EXISTS `address` (
    id          BIGINT          NOT NULL AUTO_INCREMENT,
    user_id     BIGINT          NOT NULL,
    fullname    VARCHAR(100),
    phone       VARCHAR(20),
    province    VARCHAR(100),
    district    VARCHAR(100),
    detail      TEXT,
    is_default  TINYINT         NOT NULL DEFAULT 0   COMMENT '1: địa chỉ mặc định',
    PRIMARY KEY (id),
    CONSTRAINT fk_address_user FOREIGN KEY (user_id) REFERENCES `user` (id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 3. Bảng CATEGORY — Danh mục sản phẩm
-- ============================================================
CREATE TABLE IF NOT EXISTS `category` (
    id          BIGINT          NOT NULL AUTO_INCREMENT,
    name        VARCHAR(100)    NOT NULL,
    description TEXT,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 4. Bảng PRODUCT — Sản phẩm
-- ============================================================
CREATE TABLE IF NOT EXISTS `product` (
    id              BIGINT          NOT NULL AUTO_INCREMENT,
    category_id     BIGINT,
    name            VARCHAR(255)    NOT NULL,
    description     TEXT,
    price           DECIMAL(15, 2)  NOT NULL,
    stock_quantity  INT             NOT NULL DEFAULT 0,
    active          TINYINT         NOT NULL DEFAULT 1   COMMENT '0: ngừng bán, 1: đang bán',
    created_at      DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES `category` (id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 5. Bảng PRODUCT_IMAGE — Ảnh sản phẩm
-- ============================================================
CREATE TABLE IF NOT EXISTS `product_image` (
    id          BIGINT          NOT NULL AUTO_INCREMENT,
    product_id  BIGINT          NOT NULL,
    image_url   VARCHAR(500)    NOT NULL,
    is_main     TINYINT         NOT NULL DEFAULT 0   COMMENT '1: ảnh đại diện chính',
    PRIMARY KEY (id),
    CONSTRAINT fk_product_image_product FOREIGN KEY (product_id) REFERENCES `product` (id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 6. Bảng CART — Giỏ hàng (mỗi user có 1 giỏ)
-- ============================================================
CREATE TABLE IF NOT EXISTS `cart` (
    id          BIGINT      NOT NULL AUTO_INCREMENT,
    user_id     BIGINT      NOT NULL,
    created_at  DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_cart_user (user_id),
    CONSTRAINT fk_cart_user FOREIGN KEY (user_id) REFERENCES `user` (id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 7. Bảng CART_ITEM — Chi tiết sản phẩm trong giỏ hàng
-- ============================================================
CREATE TABLE IF NOT EXISTS `cart_item` (
    id          BIGINT  NOT NULL AUTO_INCREMENT,
    cart_id     BIGINT  NOT NULL,
    product_id  BIGINT  NOT NULL,
    quantity    INT     NOT NULL DEFAULT 1,
    PRIMARY KEY (id),
    CONSTRAINT fk_cart_item_cart    FOREIGN KEY (cart_id)    REFERENCES `cart`    (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cart_item_product FOREIGN KEY (product_id) REFERENCES `product` (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 8. Bảng ORDERS — Đơn hàng (đặt tên orders vì ORDER là từ khóa SQL)
-- ============================================================
CREATE TABLE IF NOT EXISTS `orders` (
    id           BIGINT          NOT NULL AUTO_INCREMENT,
    user_id      BIGINT,
    address_id   BIGINT,
    total_price  DECIMAL(15, 2),
    status       ENUM('PENDING','CONFIRMED','SHIPPING','DELIVERED','CANCELLED')
                                 NOT NULL DEFAULT 'PENDING',
    cancel_reason TEXT,
    created_at   DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_orders_user    FOREIGN KEY (user_id)    REFERENCES `user`    (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_orders_address FOREIGN KEY (address_id) REFERENCES `address` (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 9. Bảng ORDER_DETAIL — Chi tiết sản phẩm trong đơn hàng
-- ============================================================
CREATE TABLE IF NOT EXISTS `order_detail` (
    id          BIGINT          NOT NULL AUTO_INCREMENT,
    order_id    BIGINT          NOT NULL,
    product_id  BIGINT          NOT NULL,
    quantity    INT             NOT NULL,
    price       DECIMAL(15, 2)  NOT NULL  COMMENT 'Giá tại thời điểm đặt hàng',
    PRIMARY KEY (id),
    CONSTRAINT fk_order_detail_order   FOREIGN KEY (order_id)   REFERENCES `orders`  (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_order_detail_product FOREIGN KEY (product_id) REFERENCES `product` (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 10. Bảng REVIEW — Đánh giá sản phẩm
-- ============================================================
CREATE TABLE IF NOT EXISTS `review` (
    id          BIGINT      NOT NULL AUTO_INCREMENT,
    user_id     BIGINT,
    product_id  BIGINT,
    rating      TINYINT     NOT NULL  COMMENT 'Số sao: 1-5',
    comment     TEXT,
    created_at  DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY unique_review (user_id, product_id)  COMMENT 'Mỗi user chỉ review 1 lần mỗi sản phẩm',
    CONSTRAINT fk_review_user    FOREIGN KEY (user_id)    REFERENCES `user`    (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_review_product FOREIGN KEY (product_id) REFERENCES `product` (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 11. Bảng REVIEW_IMAGE — Ảnh trong đánh giá
-- ============================================================
CREATE TABLE IF NOT EXISTS `review_image` (
    id          BIGINT          NOT NULL AUTO_INCREMENT,
    review_id   BIGINT          NOT NULL,
    image_url   VARCHAR(500)    NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_review_image_review FOREIGN KEY (review_id) REFERENCES `review` (id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 12. Bảng NOTIFICATION — Thông báo cho người dùng
-- ============================================================
CREATE TABLE IF NOT EXISTS `notification` (
    id          BIGINT          NOT NULL AUTO_INCREMENT,
    user_id     BIGINT,
    title       VARCHAR(255)    NOT NULL,
    message     TEXT,
    is_read     TINYINT         NOT NULL DEFAULT 0  COMMENT '0: chưa đọc, 1: đã đọc',
    created_at  DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_notification_user FOREIGN KEY (user_id) REFERENCES `user` (id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
