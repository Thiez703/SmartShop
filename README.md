# 🛒 SmartShop

> Nền tảng thương mại điện tử mini tích hợp AI — Xây dựng bằng Java Servlet, JSP, JDBC/JPA và Gemini API

![Java](https://img.shields.io/badge/Java-JDK%2021-orange?logo=java)
![Tomcat](https://img.shields.io/badge/Tomcat-9.x-yellow?logo=apachetomcat)
![MySQL](https://img.shields.io/badge/MySQL-9.7-blue?logo=mysql)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5.x-purple?logo=bootstrap)
![Gemini](https://img.shields.io/badge/Gemini-API-green?logo=google)
![Lombok](https://img.shields.io/badge/Lombok-1.18.32-red?logo=lombok)

---

## 📋 Mục lục

- [Giới thiệu](#giới-thiệu)
- [Tính năng](#tính-năng)
- [Công nghệ sử dụng](#công-nghệ-sử-dụng)
- [Cài đặt và chạy](#cài-đặt-và-chạy)
- [Cấu trúc project](#cấu-trúc-project)
- [Cơ sở dữ liệu](#cơ-sở-dữ-liệu)
- [Phân quyền](#phân-quyền)
- [Tích hợp AI](#tích-hợp-ai)
- [Screenshots](#screenshots)

---

## 🎯 Giới thiệu

**SmartShop** là một website thương mại điện tử mini được xây dựng theo mô hình **B2C** (Business to Consumer), phát triển bằng Java thuần (không dùng Spring Framework) theo đúng mô hình **MVC**.

Dự án được thực hiện trong khuôn khổ môn **Phát triển Web cơ bản cùng AI (Java)** tại **FPT Polytechnic**, với điểm nổi bật là tích hợp **Google Gemini API** để sinh mô tả sản phẩm tự động.

---

## ✨ Tính năng

### 👤 Khách hàng (User)
- ✅ Đăng ký, đăng nhập, đăng xuất
- ✅ Quên mật khẩu — gửi lại qua email
- ✅ Đổi mật khẩu, cập nhật thông tin tài khoản
- ✅ Quản lý nhiều địa chỉ giao hàng
- ✅ Xem sản phẩm, tìm kiếm, lọc theo danh mục & khoảng giá
- ✅ Giỏ hàng — thêm, cập nhật số lượng (Ajax), xóa sản phẩm
- ✅ Đặt hàng COD (thanh toán khi nhận hàng)
- ✅ Theo dõi trạng thái đơn hàng
- ✅ Hủy đơn hàng kèm lý do (PENDING & CONFIRMED)
- ✅ Xác nhận đã nhận hàng
- ✅ Viết, sửa, xóa đánh giá sản phẩm (kèm ảnh)
- ✅ Thông báo trong hệ thống (chuông 🔔 trên navbar)
- ✅ Email tự động: chào mừng, xác nhận đơn hàng, thay đổi trạng thái

### 🔧 Quản trị viên (Admin)
- ✅ Quản lý danh mục sản phẩm (CRUD)
- ✅ Quản lý sản phẩm (CRUD, upload nhiều ảnh)
- ✅ **AI sinh mô tả sản phẩm** tự động bằng Gemini API
- ✅ Quản lý đơn hàng — xác nhận, cập nhật trạng thái
- ✅ Quản lý người dùng — xem, cập nhật, khóa tài khoản
- ✅ Báo cáo thống kê: doanh thu, sản phẩm bán chạy, đơn hàng mới

---

## 🛠️ Công nghệ sử dụng

| Layer | Công nghệ | Phiên bản |
|---|---|---|
| **Runtime** | JDK | 21 (LTS) |
| **Server** | Apache Tomcat | 9.x |
| **Servlet** | Java Servlet API (javax.*) | 4.0 |
| **ORM** | Hibernate ORM | 5.6.x |
| **Database** | MySQL | 9.7 |
| **Connection Pool** | HikariCP | 5.x |
| **Email** | JavaMail (javax.mail) | 1.6 |
| **AI** | Google Gemini API | Latest |
| **HTTP Client** | OkHttp | 4.x |
| **JSON** | Gson | 2.10 |
| **View** | JSP + JSTL + EL | 1.2 |
| **CSS** | Bootstrap | 5.x |
| **JS** | Vanilla JS + Fetch API | ES6+ |
| **Build** | Maven | 3.x |
| **Boilerplate** | Lombok | 1.18.32 |

---

## 🚀 Cài đặt và chạy

### Yêu cầu hệ thống

- JDK 21+
- Apache Tomcat 9.x
- MySQL 9.7
- IntelliJ IDEA (khuyến nghị)
- Maven 3.x

### Bước 1 — Clone project

```bash
git clone https://github.com/your-username/smartshop.git
cd smartshop
```

### Bước 2 — Tạo database

Mở MySQL Workbench hoặc terminal, chạy script:

```sql
-- Tạo database
CREATE DATABASE smartshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Chạy script tạo bảng
source Database/database.sql

-- (Tuỳ chọn) Chạy dữ liệu mẫu
source Database/mockdata.sql
```

### Bước 3 — Cấu hình database

Mở file `src/main/resources/META-INF/persistence.xml`, cập nhật thông tin kết nối:

```xml
<property name="javax.persistence.jdbc.url"
          value="jdbc:mysql://localhost:3306/smartshop?useSSL=false&serverTimezone=UTC"/>
<property name="javax.persistence.jdbc.user" value="root"/>
<property name="javax.persistence.jdbc.password" value="YOUR_PASSWORD"/>
```

Mở file `src/main/java/util/DBUtil.java`, cập nhật:

```java
config.setJdbcUrl("jdbc:mysql://localhost:3306/smartshop?useSSL=false&serverTimezone=UTC");
config.setUsername("root");
config.setPassword("YOUR_PASSWORD");
```

### Bước 4 — Cấu hình Email (Gmail)

Mở file `src/main/java/util/EmailUtil.java`:

```java
private static final String HOST     = "smtp.gmail.com";
private static final String USERNAME = "your-email@gmail.com";
private static final String PASSWORD = "your-app-password"; // Gmail App Password
```

> ⚠️ Dùng **Gmail App Password**, không dùng mật khẩu Gmail thường.
> Tạo tại: Google Account → Security → 2-Step Verification → App Passwords

### Bước 5 — Cấu hình Gemini API

Mở file `src/main/java/util/AIConfig.java`:

```java
public static final String GEMINI_API_KEY = "YOUR_GEMINI_API_KEY";
```

> 🔑 Lấy API key miễn phí tại: [https://aistudio.google.com/apikey](https://aistudio.google.com/apikey)

### Bước 6 — Tạo tài khoản Admin

Chạy SQL để tạo tài khoản admin đầu tiên:

```sql
INSERT INTO user (username, password, fullname, email, is_admin, active)
VALUES ('admin', SHA2('admin123', 256), 'Administrator', 'admin@smartshop.com', 1, 1);
```

### Bước 7 — Build và Deploy

```bash
# Build với Maven
mvn clean package

# Copy file .war vào Tomcat webapps
cp target/smartshop.war /path/to/tomcat/webapps/

# Hoặc deploy trực tiếp trong IntelliJ IDEA
# Run → Edit Configurations → Tomcat Server → Local
```

### Bước 8 — Truy cập

| URL | Mô tả |
|---|---|
| `http://localhost:8080/smartshop/` | Trang chủ khách hàng |
| `http://localhost:8080/smartshop/admin` | Trang quản trị (cần login Admin) |
| `http://localhost:8080/smartshop/login` | Trang đăng nhập |

---

## 📁 Cấu trúc project

```
SmartShop/
├── src/
│   └── main/
│       ├── java/
│       │   ├── controller/          ← Servlets (xử lý request)
│       │   │   ├── admin/           ← Servlet cho Admin
│       │   │   └── customer/        ← Servlet cho Customer
│       │   ├── dao/                 ← Data Access Object
│       │   │   ├── impl/            ← Implements DAO
│       │   │   └── interfaces/      ← DAO interfaces
│       │   ├── entity/              ← JPA Entity classes
│       │   ├── service/             ← Business logic
│       │   │   ├── EmailService.java
│       │   │   └── AIService.java
│       │   ├── filter/              ← Security filters
│       │   │   ├── LoginFilter.java
│       │   │   └── AdminFilter.java
│       │   └── util/                ← Tiện ích
│       │       ├── DBUtil.java      ← JDBC + HikariCP
│       │       ├── EmailUtil.java   ← JavaMail
│       │       └── AIConfig.java    ← Gemini API config
│       ├── resources/
│       │   └── META-INF/
│       │       └── persistence.xml  ← JPA config
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── views/
│           │   │   ├── admin/       ← JSP trang Admin
│           │   │   ├── customer/    ← JSP trang Customer
│           │   │   └── common/      ← header, footer, menu
│           │   └── web.xml
│           ├── assets/
│           │   ├── css/             ← Custom CSS
│           │   ├── js/              ← Custom JS
│           │   └── images/          ← Ảnh tĩnh
│           └── uploads/             ← Ảnh upload (SP, review)
│               ├── products/
│               └── reviews/
├── Database/
│   ├── database.sql                 ← Script tạo bảng
│   └── mockdata.sql                 ← Dữ liệu mẫu
├── BaoCao/
│   └── BaoCao.docx                 ← Tài liệu báo cáo
├── pom.xml
└── README.md
```

---

## 🗄️ Cơ sở dữ liệu

**12 bảng chính:**

```
user          → Tài khoản người dùng
address       → Địa chỉ giao hàng
category      → Danh mục sản phẩm
product       → Sản phẩm
product_image → Ảnh sản phẩm
cart          → Giỏ hàng
cart_item     → Sản phẩm trong giỏ
order         → Đơn hàng
order_detail  → Chi tiết đơn hàng
review        → Đánh giá sản phẩm
review_image  → Ảnh đánh giá
notification  → Thông báo hệ thống
```

**Luồng trạng thái đơn hàng:**

```
PENDING → CONFIRMED → SHIPPING → DELIVERED
    ↘           ↘
     CANCELLED   CANCELLED
```

---

## 🔐 Phân quyền

| Chức năng | Guest | User | Admin |
|---|:---:|:---:|:---:|
| Xem sản phẩm | ✅ | ✅ | ✅ |
| Đăng ký / Đăng nhập | ✅ | ❌ | ❌ |
| Giỏ hàng & Đặt hàng | ❌ | ✅ | ✅ |
| Đánh giá sản phẩm | ❌ | ✅ | ✅ |
| Quản lý sản phẩm | ❌ | ❌ | ✅ |
| Quản lý đơn hàng | ❌ | ❌ | ✅ |
| Báo cáo thống kê | ❌ | ❌ | ✅ |
| AI sinh mô tả | ❌ | ❌ | ✅ |

Kiểm soát bằng 2 Filter:
- **LoginFilter** — bảo vệ `/cart/*`, `/order/*`, `/account/*`
- **AdminFilter** — bảo vệ `/admin/*`

---

## 🤖 Tích hợp AI

SmartShop tích hợp **Google Gemini API** cho 2 tính năng:

### 1. Sinh mô tả sản phẩm tự động
Admin nhập tên sản phẩm và từ khóa → AI tự động tạo mô tả chuẩn marketing → Admin xem và lưu.

```
Admin nhập: "Áo thun nam, cotton, thoáng mát"
      ↓
Gemini API phân tích
      ↓
AI trả về mô tả hoàn chỉnh → điền vào form
```

### 2. Tìm kiếm thông minh *(tính năng mở rộng)*
User gõ tự nhiên → AI phân tích thành bộ filter → query database.

---

## 👨‍💻 Tác giả

**[ Huỳnh Chí Thiện ]**
- GitHub: [Thiez703](https://github.com/Thiez703/SmartShop.git)
- Email: huynhchithien151@gmail.com

---

## 📄 License

Dự án được thực hiện cho mục đích học tập tại **FPT Polytechnic**.

---

*Được xây dựng với ❤️ bằng Java*