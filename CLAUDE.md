# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

SmartShop is a Java EE web application (WAR) built with Maven, targeting **Tomcat 9** (`javax.servlet` 4.0 / Java EE 8 APIs — not Jakarta EE). Compiled with **Java 21**. ORM is Hibernate 5.6 + HikariCP pooling. Testing uses JUnit 4.

## Build & Run Commands

```bash
# Build (produces target/SmartShop-1.0-SNAPSHOT.war)
./mvnw clean package

# Run tests
./mvnw test

# Run a single test class
./mvnw test -Dtest=YourTestClassName

# Skip tests during build
./mvnw clean package -DskipTests
```

Deploy `target/SmartShop-1.0-SNAPSHOT.war` to Tomcat 9 (not Tomcat 10+, which uses Jakarta namespace). No embedded server is configured. The app context root is `/SmartShop` (capital S), so the home page is at `http://localhost:8080/SmartShop/`.

## Configuration

**Two separate config files — do not confuse them:**

- `src/main/resources/config.properties` — used by `DBUtil` (raw JDBC) and `EmailUtil`. Covers `db.*`, `mail.*`, `ai.gemini.*`, `app.*`.
- `src/main/resources/META-INF/persistence.xml` — used by JPA/Hibernate. DB connection is **hardcoded** here (not read from `config.properties`). Update both files if changing DB credentials.

Run `Database/database.sql` to create the schema, then optionally `Database/mockdata.sql` for sample data. `hbm2ddl.auto=validate` means Hibernate checks but never modifies the schema.

The JPA persistence unit name is `SmartShopPU` (referenced in `JPAUtil` and `persistence.xml`).

## Architecture

```
Controller (Servlet) → DAO → Entity (JPA)
```

The Service layer is not yet implemented. Controllers currently call DAOs directly.

| Layer | Package | Notes |
|---|---|---|
| Entities | `com.smartshop.entity` | 12 Lombok+JPA entities |
| DAOs | `com.smartshop.dao` | Single concrete classes (no interface/impl split): `UserDAO`, `ProductDAO`, `CategoryDAO`, `CartDAO`, `OrderDAO`, `AddressDAO`, `ReviewDAO`, `NotificationDAO` |
| Services | `com.smartshop.service` | Not yet implemented |
| Controllers | `com.smartshop.controller` | Auth: `Login`, `Register`, `Logout`, `ForgotPassword`, `Profile`, `Search`; `customer.*`: `Home`, `ProductList`, `ProductDetail`, `Cart`, `Checkout`, `OrderList`, `OrderDetail`, `OrderSuccess`, `Category`, `Review`, `Notification`; `admin.*`: `Dashboard`, `Product`, `Order`, `User`, `Category`, `Report`, `AI` |
| Filters | `com.smartshop.filter` | `CharsetFilter` (UTF-8, `/*` via web.xml); `LoginFilter`, `AdminFilter`, and `BadgeFilter` use `@WebFilter` annotation |
| Utilities | `com.smartshop.util` | `JPAUtil`, `DBUtil`, `EmailUtil`, `NotificationUtil` |
| Listeners | `com.smartshop.listener` | `AppContextListener` — calls `JPAUtil.shutdown()` on app destroy |

**Two database access paths exist in parallel:**
1. **JPA/Hibernate** via `JPAUtil.getEntityManager()` — use for all entity CRUD.
2. **Raw JDBC** via `DBUtil.getConnection()` — use only for complex queries where JPA is impractical.

## DAO Pattern

All DAOs use `JPAUtil.getEntityManager()` directly (no injection). The pattern for each method:

```java
EntityManager em = JPAUtil.getEntityManager();
try {
    em.getTransaction().begin();
    // ... work ...
    em.getTransaction().commit();
} catch (Exception e) {
    if (em.getTransaction().isActive()) em.getTransaction().rollback();
    throw e;
} finally {
    em.close();
}
```

Read-only queries skip `begin`/`commit`. See `UserDAO` as the reference implementation.

## Authentication & Filters

- Session attribute: `sessionUser` (stores the `User` entity)
- Role check: `user.isAdmin()` → redirects to `/admin`; otherwise `/home`
- Password hashing: BCrypt (`org.mindrot.jbcrypt`)
- Logged-in check: `req.getSession(false) != null && session.getAttribute("sessionUser") != null`

**Filter rules (both use `@WebFilter`, registered automatically by Tomcat):**
- `LoginFilter` — guards `/cart/*`, `/orders/*`, `/account/*`, `/review/*`, `/profile`, `/checkout`, `/order-success`, `/logout`; unauthenticated users are redirected to `/login?redirect=<original-url>`
- `AdminFilter` — guards `/admin` and `/admin/*`; unauthenticated → redirect `/login`; non-admin → forward `403.jsp`

## JSP Views

Views are under `src/main/webapp/WEB-INF/views/` split by role:
- `auth/` — login, register, forgot-password
- `common/` — header, footer, 403, 404, 500
- `customer/` — home, product-list, product-detail, cart, checkout, orders, review, notifications
- `admin/` — dashboard, product/order/user management, reports, ai-tools; layout in `admin/layout/`
- `account/` — profile

Static assets: `src/main/webapp/assets/{css,js,images}/`. User uploads: `src/main/webapp/uploads/{products,reviews}/`.

## Entity Model

- `User` → `Address` (1:N), `Cart` (1:1), `Order` (1:N), `Review` (1:N), `Notification` (1:N)
- `Category` → `Product` (1:N)
- `Product` → `ProductImage` (1:N), `CartItem` (1:N), `OrderDetail` (1:N), `Review` (1:N)
- `Cart` → `CartItem` (1:N)
- `Order` → `OrderDetail` (1:N); uses `OrderStatus` enum with flow:
  `PENDING → CONFIRMED → SHIPPING → DELIVERED` (CANCELLED is reachable from PENDING or CONFIRMED)
- `Review` → `ReviewImage` (1:N)

All entities use Lombok (`@Getter`, `@Setter`, `@Builder`, `@NoArgsConstructor`, `@AllArgsConstructor`). Note: entities use `@Getter`/`@Setter` individually rather than `@Data` to avoid Lombok's `equals`/`hashCode` on JPA entities. Fetch strategy is `LAZY` throughout.

## AI Integration

`AdminAIServlet` (`/admin/ai`) calls Google Gemini API via OkHttp + Gson. The API key and endpoint URL are read from `config.properties` (`ai.gemini.api.key`, `ai.gemini.url`). The model used is `gemini-pro`. When adding AI features, keep HTTP call logic in the servlet or a dedicated helper — the `com.smartshop.service` package exists in the README but has no source files yet.
