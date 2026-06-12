package com.smartshop.entity;

import lombok.*;

import javax.persistence.*;
import java.time.LocalDateTime;

/**
 * Entity ánh xạ bảng `notifications` — thông báo gửi đến người dùng.
 */
@Entity
@Table(name = "notifications")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString(exclude = {"user"})
public class Notification {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private User user;

    /** Loại thông báo: ORDER_PLACED | ORDER_CONFIRMED | ORDER_SHIPPING | ORDER_DELIVERED | ORDER_CANCELLED | NEW_ORDER_ADMIN */
    @Column(name = "type", nullable = false, length = 50)
    private String type;

    @Column(name = "title", nullable = false, length = 255)
    private String title;

    @Column(name = "message", columnDefinition = "TEXT")
    private String message;

    /** URL chuyển đến khi click thông báo */
    @Column(name = "link", length = 500)
    private String link;

    /** 0: chưa đọc, 1: đã đọc */
    @Column(name = "is_read", nullable = false, columnDefinition = "TINYINT")
    private boolean isRead;

    /**
     * updatable = false để đảm bảo giá trị createdAt không bị thay đổi sau khi bản ghi đã được tạo.
     */
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @PrePersist
    protected void onCreate() {
        if (createdAt == null) {
            createdAt = LocalDateTime.now();
        }
    }
}
