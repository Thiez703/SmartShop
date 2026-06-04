# 🛒 SmartShop

> Nền tảng thương mại điện tử mini tích hợp AI — Xây dựng bằng Java Servlet, JSP, JPA/Hibernate và Gemini API

![Java](https://img.shields.io/badge/Java-JDK%2021-orange?logo=java)
![Tomcat](https://img.shields.io/badge/Tomcat-9.x-yellow?logo=apachetomcat)
![MySQL](https://img.shields.io/badge/MySQL-8%2B-blue?logo=mysql)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5.x-purple?logo=bootstrap)
![Gemini](https://img.shields.io/badge/Gemini-API-green?logo=google)
![Lombok](https://img.shields.io/badge/Lombok-1.18.x-red)

---

## Mục lục

- [Giới thiệu](#giới-thiệu)
- [Tính năng](#tính-năng)
- [Công nghệ sử dụng](#công-nghệ-sử-dụng)
- [Cài đặt và chạy](#cài-đặt-và-chạy)
- [Cấu trúc project](#cấu-trúc-project)
- [Cơ sở dữ liệu](#cơ-sở-dữ-liệu)
- [Phân quyền](#phân-quyền)
- [Tích hợp AI](#tích-hợp-ai)
- [Tác giả](#tác-giả)

---

## Giới thiệu

**SmartShop** là website thương mại điện tử mini theo mô hình **B2C**, xây dựng bằng Java thuần (không dùng Spring) theo kiến trúc **MVC**:

```
Controller (Servlet) → DAO → Entity (JPA/Hibernate)
```

Dự án thực hiện trong môn **Phát triển Web với Java** tại **FPT Polytechnic**, nổi bật với tích hợp **Google Gemini API** để sinh mô tả sản phẩm tự động.

---

## Tính năng

### Khách hàng (User)
- Đăng ký, đăng nhập, đăng xuất; quên mật khẩu qua email
- Cập nhật thông tin tài khoản, đổi mật khẩu, quản lý nhiều địa chỉ giao hàng
- Xem sản phẩm, tìm kiếm, lọc theo danh mục & khoảng giá
- Giỏ hàng — thêm, cập nhật số lượng (Ajax), xóa sản phẩm
- Đặt hàng COD, theo dõi & hủy đơn hàng (kèm lý do)
- Xác nhận đã nhận hàng
- Viết, sửa, xóa đánh giá sản phẩm (kèm ảnh)
- Thông báo trong hệ thống (chuông trên navbar)
- Email tự động: chào mừng, xác nhận đơn hàng, thay đổi trạng thái

### Quản trị viên (Admin)
- Quản lý danh mục sản phẩm (CRUD)
- Quản lý sản phẩm (CRUD, upload nhiều ảnh)
- **AI sinh mô tả sản phẩm** tự động bằng Gemini API
- Quản lý đơn hàng — xác nhận, cập nhật trạng thái
- Quản lý người dùng — xem, cập nhật, khóa tài khoản
- Báo cáo thống kê: doanh thu, sản phẩm bán chạy, đơn hàng mới

---

## Công nghệ sử dụng

| Layer | Công nghệ | Phiên bản |
|---|---|---|
| **Runtime** | JDK | 21 (LTS) |
| **Server** | Apache Tomcat | 9.x |
| **Servlet API** | javax.servlet (Java EE 8) | 4.0 |
| **ORM** | Hibernate | 5.6.x |
| **Connection Pool** | HikariCP | 5.x |
| **Database** | MySQL | 8+ |
| **Email** | JavaMail (javax.mail) | 1.6 |
| **AI** | Google Gemini API | gemini-pro |
| **HTTP Client** | OkHttp | 4.x |
| **JSON** | Gson | 2.10 |
| **View** | JSP + JSTL + EL | — |
| **CSS/JS** | Bootstrap 5, Vanilla JS (Fetch API) | — |
| **Build** | Maven Wrapper (`mvnw`) | 3.x |
| **Boilerplate** | Lombok | 1.18.x |

---

## Cài đặt và chạy

### Yêu cầu

- JDK 21+
- Apache Tomcat **9.x** (không dùng Tomcat 10+ — khác namespace `jakarta.*`)
- MySQL 8+
- IntelliJ IDEA (khuyến nghị)

### Bước 1 — Clone project

```bash
git clone https://github.com/Thiez703/SmartShop.git
cd SmartShop
```

### Bước 2 — Tạo database

```sql
source Database/database.sql

-- (Tùy chọn) Dữ liệu mẫu
source Database/mockdata.sql
```

### Bước 3 — Cấu hình database

Cần cập nhật **2 file** (cả hai đều hardcode thông tin kết nối riêng biệt):

**`src/main/resources/config.properties`** — dùng bởi DBUtil (raw JDBC) và EmailUtil:

```properties
db.url=jdbc:mysql://localhost:3306/smartshop?useSSL=false&serverTimezone=Asia/Ho_Chi_Minh&characterEncoding=UTF-8&allowPublicKeyRetrieval=true
db.username=root
db.password=YOUR_PASSWORD
```

**`src/main/resources/META-INF/persistence.xml`** — dùng bởi JPA/Hibernate:

```xml
<property name="hibernate.hikari.jdbcUrl"
          value="jdbc:mysql://localhost:3306/smartshop?useSSL=false&amp;serverTimezone=Asia/Ho_Chi_Minh&amp;characterEncoding=UTF-8&amp;allowPublicKeyRetrieval=true"/>
<property name="hibernate.hikari.username" value="root"/>
<property name="hibernate.hikari.password" value="YOUR_PASSWORD"/>
```

### Bước 4 — Cấu hình Email (Gmail)

Trong `src/main/resources/config.properties`:

```properties
mail.username=your-email@gmail.com
mail.password=your-app-password
mail.from=SmartShop <your-email@gmail.com>
```

> Dùng **Gmail App Password**, không dùng mật khẩu thường.
> Tạo tại: Google Account → Security → 2-Step Verification → App Passwords

### Bước 5 — Cấu hình Gemini API

Trong `src/main/resources/config.properties`:

```properties
ai.gemini.api.key=YOUR_GEMINI_API_KEY
```

> Lấy API key miễn phí tại: https://aistudio.google.com/apikey

### Bước 6 — Build và Deploy

```bash
# Build (tạo target/SmartShop-1.0-SNAPSHOT.war)
./mvnw clean package -DskipTests

# Deploy: copy file .war vào thư mục webapps của Tomcat 9
# Hoặc cấu hình Tomcat Server trong IntelliJ IDEA
```

### Bước 7 — Truy cập

| URL | Mô tả |
|---|---|
| `http://localhost:8080/SmartShop/` | Trang chủ |
| `http://localhost:8080/SmartShop/login` | Đăng nhập |
| `http://localhost:8080/SmartShop/admin` | Quản trị (cần tài khoản Admin) |

> Context root là `/SmartShop` (chữ S hoa).

---

## Cấu trúc project

```
SmartShop/
├── src/main/
│   ├── java/com/smartshop/
│   │   ├── controller/          ← Servlets xử lý request
│   │   │   ├── admin/           ← Dashboard, Product, Order, User, Category, Report, AI
│   │   │   └── customer/        ← Home, ProductList, ProductDetail, Cart, Checkout,
│   │   │                           OrderList, OrderDetail, OrderSuccess, Category,
│   │   │                           Review, Notification
│   │   ├── dao/                 ← DAO (concrete classes, không có interface/impl)
│   │   │                           UserDAO, ProductDAO, CategoryDAO, CartDAO,
│   │   │                           OrderDAO, AddressDAO, ReviewDAO, NotificationDAO
│   │   ├── entity/              ← 12 JPA Entity + OrderStatus enum
│   │   ├── filter/              ← LoginFilter, AdminFilter, BadgeFilter, CharsetFilter
│   │   ├── listener/            ← AppContextListener (shutdown JPAUtil)
│   │   └── util/                ← JPAUtil, DBUtil, EmailUtil, NotificationUtil
│   ├── resources/
│   │   ├── config.properties    ← DB, Email, AI, App config
│   │   └── META-INF/
│   │       └── persistence.xml  ← JPA/Hibernate config (DB hardcoded riêng)
│   └── webapp/
│       ├── WEB-INF/
│       │   ├── views/
│       │   │   ├── admin/       ← JSP trang Admin + layout/
│       │   │   ├── auth/        ← login, register, forgot-password
│       │   │   ├── customer/    ← home, product, cart, checkout, orders, review, notifications
│       │   │   ├── account/     ← profile
│       │   │   └── common/      ← header, footer, 403, 404, 500
│       │   └── web.xml
│       ├── assets/{css,js,images}/
│       └── uploads/{products,reviews}/
├── Database/
│   ├── database.sql             ← Script tạo schema
│   └── mockdata.sql             ← Dữ liệu mẫu
└── pom.xml
```

---

## Cơ sở dữ liệu

12 bảng chính:

```
user          → Tài khoản người dùng
address       → Địa chỉ giao hàng
category      → Danh mục sản phẩm
product       → Sản phẩm
product_image → Ảnh sản phẩm
cart          → Giỏ hàng (1:1 với user)
cart_item     → Sản phẩm trong giỏ
order         → Đơn hàng
order_detail  → Chi tiết đơn hàng
review        → Đánh giá sản phẩm
review_image  → Ảnh đánh giá
notification  → Thông báo hệ thống
```

Luồng trạng thái đơn hàng:

```
PENDING → CONFIRMED → SHIPPING → DELIVERED
    ↘           ↘
     CANCELLED   CANCELLED
```

> `hbm2ddl.auto=validate` — Hibernate chỉ kiểm tra schema, không tự tạo/sửa bảng.

---

## Phân quyền

| Chức năng | Guest | User | Admin |
|---|:---:|:---:|:---:|
| Xem sản phẩm, tìm kiếm | ✅ | ✅ | ✅ |
| Đăng ký / Đăng nhập | ✅ | ❌ | ❌ |
| Giỏ hàng & Đặt hàng | ❌ | ✅ | ✅ |
| Đánh giá sản phẩm | ❌ | ✅ | ✅ |
| Thông báo | ❌ | ✅ | ✅ |
| Quản lý sản phẩm / danh mục | ❌ | ❌ | ✅ |
| Quản lý đơn hàng / người dùng | ❌ | ❌ | ✅ |
| Báo cáo thống kê | ❌ | ❌ | ✅ |
| AI sinh mô tả sản phẩm | ❌ | ❌ | ✅ |

Kiểm soát bằng 3 Filter (`@WebFilter`):
- **LoginFilter** — bảo vệ `/cart/*`, `/orders/*`, `/account/*`, `/review/*`, `/profile`, `/checkout`, `/order-success`, `/logout`
- **AdminFilter** — bảo vệ `/admin` và `/admin/*`; không phải admin → forward `403.jsp`
- **BadgeFilter** — inject số thông báo chưa đọc vào request cho navbar

---

## Tích hợp AI

`AdminAIServlet` (`/admin/ai`) gọi **Google Gemini API** qua OkHttp + Gson.

Admin nhập tên sản phẩm và từ khóa → AI sinh mô tả marketing hoàn chỉnh → điền vào form tạo/sửa sản phẩm.

Cấu hình tại `config.properties`:
```properties
ai.gemini.api.key=...
ai.gemini.url=https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent
```

---

## Tác giả

**Huỳnh Chí Thiện**
- GitHub: [Thiez703](https://github.com/Thiez703/SmartShop.git)
- Email: huynhchithien151@gmail.com

---

*Dự án thực hiện cho mục đích học tập tại **FPT Polytechnic**.*
