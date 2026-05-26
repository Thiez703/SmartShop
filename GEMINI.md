# SmartShop Project Instructions

This document provides a comprehensive overview, architectural guidelines, and development workflows for the **SmartShop** project.

## Project Overview

**SmartShop** is a B2C (Business to Consumer) e-commerce platform built using the Java Servlet/JSP stack. It features a modern integration with **Google Gemini API** for AI-driven capabilities like automated product description generation.

- **Primary Language:** Java 21 (LTS)
- **Web Server:** Apache Tomcat 9.x
- **Build Tool:** Maven 3.x
- **Database:** MySQL 9.7+
- **ORM:** Hibernate 5.6.x (JPA 2.2)
- **Connection Pool:** HikariCP 5.x
- **AI Integration:** Google Gemini API
- **UI Framework:** JSP, JSTL, Bootstrap 5.x, Vanilla JavaScript

## Project Structure

```text
SmartShop/
├── src/
│   └── main/
│       ├── java/com/smartshop/
│       │   ├── controller/   # Servlets handling web requests
│       │   │   ├── admin/      # Admin-only servlets
│       │   │   └── customer/   # Customer-facing servlets
│       │   ├── dao/          # Data Access Object layer
│       │   │   ├── interfaces/ # DAO interfaces
│       │   │   └── impl/       # JPA/JDBC implementations
│       │   ├── entity/       # JPA Entity classes (User, Product, Order, etc.)
│       │   ├── filter/       # Security and utility filters (Charset, Login, Admin)
│       │   ├── service/      # Business logic and external services (AI, Email)
│       │   └── util/         # Utility classes (DBUtil, EmailUtil)
│       ├── resources/
│       │   ├── META-INF/
│       │   │   └── persistence.xml # JPA/Hibernate configuration
│       │   └── config.properties   # Application-wide properties (DB, Email, AI)
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── views/      # JSP templates (hidden from direct access)
│           │   └── web.xml     # Deployment descriptor
│           ├── assets/         # Static files (CSS, JS, Images)
│           └── uploads/        # User-uploaded files (Products, Reviews)
├── Database/
│   ├── database.sql           # Schema definition
│   └── mockdata.sql           # Sample data for development
└── pom.xml                    # Maven project configuration
```

## Setup & Configuration

### Prerequisites
- JDK 21+
- Maven 3.x
- Apache Tomcat 9.x
- MySQL 9.7+

### Configuration Files
1.  **Database & API Keys:** Update `src/main/resources/config.properties` with your MySQL credentials, Gmail App Password, and Gemini API Key.
2.  **JPA Configuration:** Update `src/main/resources/META-INF/persistence.xml` to match your database settings if they differ from `config.properties`.

## Building and Running

### Build the Project
Use the included Maven wrapper or your local Maven installation:
```bash
./mvnw clean package
```
This generates `target/SmartShop-1.0-SNAPSHOT.war`.

### Running with Tomcat
1.  Deploy the generated `.war` file to the `webapps` directory of your Tomcat installation.
2.  Start Tomcat.
3.  Access the application at `http://localhost:8080/SmartShop` (or your configured context path).

### Database Initialization
Execute the SQL scripts in the `Database/` directory:
1.  `database.sql` (Creates tables)
2.  `mockdata.sql` (Optional: Seeds initial data)

## Development Conventions

### Architecture: MVC
- **Model:** JPA Entities in `com.smartshop.entity` and DAOs in `com.smartshop.dao`.
- **View:** JSP files located under `WEB-INF/views/`. Use JSTL tags and EL for dynamic content.
- **Controller:** Servlets in `com.smartshop.controller` manage request flow and delegate to services.

### Coding Standards
- **Naming:** Follow standard Java camelCase conventions. Packages are `com.smartshop.*`.
- **Lombok:** Use Lombok annotations (`@Data`, `@NoArgsConstructor`, `@AllArgsConstructor`, `@Builder`) to minimize boilerplate in Entity and DTO classes.
- **Error Handling:** Use custom error pages (404, 500) defined in `web.xml`.
- **Database:** 
    - Use `DBUtil.getConnection()` for raw JDBC tasks.
    - Use JPA `EntityManager` for entity-based operations.
    - Always close connections or return them to the pool.

### AI Integration
- External AI logic should reside in `com.smartshop.service`.
- AI configuration (API keys, URLs) should be retrieved from `config.properties`.

## Testing
- Unit tests should be placed in `src/test/java`.
- Use JUnit 4 (as specified in `pom.xml`).
- Run tests using: `mvn test`.
