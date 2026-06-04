# SmartShop Project Instructions

## Project Overview
**SmartShop** is a B2C e-commerce platform built with the Java Servlet/JSP stack. It utilizes a modern architecture with JPA/Hibernate for database interactions and integrates with the Google Gemini API for AI-driven capabilities.

- **Primary Language:** Java (JDK 21+)
- **Web Server:** Apache Tomcat 9.x
- **Build Tool:** Maven 3.x
- **Database:** MySQL
- **ORM:** Hibernate (JPA)
- **UI Framework:** JSP, JSTL, Bootstrap 5.x, Vanilla CSS/JS

## Project Structure
- `src/main/java/com/smartshop/`: Main Java source code.
  - `controller/`: Servlets handling web requests (Customer and Admin).
  - `dao/`: Data Access Objects for database operations.
  - `entity/`: JPA Entity classes (`Product`, `User`, `Review`, etc.).
  - `filter/`: Security and utility filters (`CharsetFilter`, `LoginFilter`).
- `src/main/webapp/`: Web resources.
  - `WEB-INF/views/`: Protected JSP templates.
  - `assets/`: Static files (CSS, JS, Images).
  - `uploads/`: Directories for user-uploaded content (`products/`, `reviews/`).
- `pom.xml`: Maven configuration and dependencies.

## Building and Running
1. **Build the Project:**
   Use the included Maven wrapper to clean and package the application into a `.war` file:
   ```bash
   ./mvnw clean package
   ```
   This will generate `SmartShop-1.0-SNAPSHOT.war` (or similar) in the `target/` directory.

2. **Run the Application:**
   Deploy the generated `.war` file to your Apache Tomcat `webapps` directory and start the Tomcat server. Access the application via your configured context path (e.g., `http://localhost:8080/SmartShop`).

3. **Database Setup:**
   Ensure your MySQL server is running. Update the database credentials in `src/main/resources/config.properties` and verify `src/main/resources/META-INF/persistence.xml`.

## Development Conventions
- **MVC Architecture:** Strictly separate concerns. Servlets act as Controllers, JSPs act as Views, and Entities/DAOs act as the Model.
- **JPA/Hibernate:** Use `EntityManager` for database operations. Ensure transactions are properly managed (begin, commit, rollback) and connections are closed.
- **Frontend:** Use JSTL (`<c:forEach>`, `<c:choose>`, etc.) and Expression Language (`${}`) in JSP files. Avoid writing raw Java code (`<% %>`) in JSPs.
- **File Uploads:** Uploaded files should be saved relative to the web application context (e.g., `/uploads/products/`, `/uploads/reviews/`) and referenced via their relative URL combined with the `contextPath` in the frontend.
