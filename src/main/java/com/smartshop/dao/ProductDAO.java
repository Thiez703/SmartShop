package com.smartshop.dao;
// ĐÃ ĐỌC
import com.smartshop.entity.OrderStatus;
import com.smartshop.entity.Product;
import com.smartshop.entity.ProductImage;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.persistence.Query;
import javax.persistence.TypedQuery;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

public class ProductDAO {

    //đã hiểu
    // customer gọi hàm này để luôn lọc active = true
    public List<Product> findFiltered(List<Long> categoryIds, Long minPrice, Long maxPrice, Integer minRating, String sortBy,
                                      String keyword, int page, int pageSize) {

        return findFiltered(categoryIds, minPrice, maxPrice, minRating, sortBy, keyword,
                page, pageSize, Boolean.TRUE);
    }
    //đã hiểu
    // admin gọi hàm này để có thể lọc được tất ca điều kiện
    public List<Product> findFiltered(List<Long> categoryIds, Long minPrice, Long maxPrice, Integer minRating, String sortBy,
                                      String keyword, int page, int pageSize, Boolean active) {
        EntityManager em = JPAUtil.getEntityManager();
        try {

            // ── BƯỚC 1: Xây câu query ──────────────────────────
            String where = buildWhere(categoryIds, minPrice, maxPrice, minRating, keyword, active);

            // ── BƯỚC 2: Lấy danh sách id theo phân trang ───────
            TypedQuery<Long> idQuery = em.createQuery(
                    buildIdQuery(where, sortBy), Long.class);
            setFilterParams(idQuery, categoryIds, minPrice, maxPrice, minRating, keyword, active);
            idQuery.setFirstResult((page - 1) * pageSize); //Tính số dòng phải bỏ , vd page=3 → (3-1) * 12 = 24 → bỏ qua 24 dòng
            idQuery.setMaxResults(pageSize); // số dòng tếp theo can lay
            List<Long> ids = idQuery.getResultList();

            // ── BƯỚC 3: Không có kết quả → trả về rỗng ─────────
            if (ids.isEmpty()) return Collections.emptyList();

            // ── BƯỚC 4: Lấy Product đầy đủ theo id ─────────────
            List<Product> products = em.createQuery(
                            "SELECT DISTINCT p FROM Product p " +
                                    "JOIN FETCH p.category " +
                                    "LEFT JOIN FETCH p.images " +
                                    "WHERE p.id IN :ids",
                            Product.class)
                    .setParameter("ids", ids)
                    .getResultList();

            // ── BƯỚC 5: Sắp xếp lại đúng thứ tự phân trang ─────

            // Tạo Map để tra cứu nhanh theo id
            Map<Long, Product> map = products.stream()
                    .collect(Collectors.toMap(
                            Product::getId,  // key = id
                            p -> p   // value = Product
                    ));

            // Sắp xếp lại theo đúng thứ tự ids
            return ids.stream()
                    .map(map::get)              // tra Map theo id
                    .filter(Objects::nonNull)   // bỏ qua null (tỷ lệ null rất thấp)
                    .collect(Collectors.toList()); // gộp thành List

        } finally {
            em.close();
        }
    }
    //đã hiểu
    /**
     * Dùng cho customer-facing (luôn lọc active = true).đã bỏ 3 thuộc tính của phân trang
     */
    public long countFiltered(List<Long> categoryIds, Long minPrice, Long maxPrice,
                              Integer minRating, String keyword) {
        return countFiltered(categoryIds, minPrice, maxPrice, minRating, keyword, Boolean.TRUE);
    }
    //đã hiểu
    /**
     * Dùng cho admin — active: true/false/null (= tất cả).đã bỏ 3 thuộc tính của phân trang
     */
    public long countFiltered(List<Long> categoryIds, Long minPrice, Long maxPrice,
                              Integer minRating, String keyword, Boolean active) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(categoryIds, minPrice, maxPrice, minRating, keyword, active);
            TypedQuery<Long> q = em.createQuery(
                    "SELECT COUNT(p) FROM Product p " + where, Long.class);
            setFilterParams(q, categoryIds, minPrice, maxPrice, minRating, keyword, active);
            return q.getSingleResult();
        } finally {
            em.close();
        }
    }

    // đã hiểu
    //Tìm 1 sản phẩm theo id, kèm theo ảnh và danh mục, chỉ lấy SP đang bán
    public Optional<Product> findByIdWithDetails(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Product> result = em.createQuery(
                            "SELECT p FROM Product p " +
                                    "LEFT JOIN FETCH p.images " +
                                    "LEFT JOIN FETCH p.category " +
                                    "WHERE p.id = :id AND p.active = true",
                            Product.class)
                    .setParameter("id", id)
                    .getResultList();
            return result.stream().findFirst(); //dùng findFirst vì an toàn khi lấy list rỗng
        } finally {
            em.close();
        }
    }
    // đã hiểu
    //Tìm các sản phẩm liên quan cùng danh mục, loại trừ sản phẩm đang xem
    public List<Product> findRelated(Long categoryId, Long excludeId, int limit) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Long> ids = em.createQuery(
                            "SELECT p.id FROM Product p " +                         //khác cái đang xem
                                    "WHERE p.active = true AND p.category.id = :catId AND p.id <> :excludeId " +
                                    "ORDER BY p.createdAt DESC",
                            Long.class)
                    .setParameter("catId", categoryId)
                    .setParameter("excludeId", excludeId)
                    .setMaxResults(limit)
                    .getResultList();

            if (ids.isEmpty()) return Collections.emptyList();

            return em.createQuery(
                            "SELECT DISTINCT p FROM Product p " +
                                    "JOIN FETCH p.category " +
                                    "LEFT JOIN FETCH p.images " +
                                    "WHERE p.id IN :ids",
                            Product.class)
                    .setParameter("ids", ids)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // dùng cho admin (không lọc active = true, fetch category và images)
    public Product findByIdForAdmin(long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Product> result = em.createQuery(
                            "SELECT p FROM Product p " +
                                    "LEFT JOIN FETCH p.images " +
                                    "LEFT JOIN FETCH p.category " +
                                    "WHERE p.id = :id",
                            Product.class)
                    .setParameter("id", id)
                    .getResultList();
            return result.isEmpty() ? null : result.get(0);
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public Product findById(long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Product.class, id);
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public void save(Product product) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(product);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public void update(Product product) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(product);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }


        //đã hiểu
    //Hoàn lại tồn kho khi đơn hàng bị hủy, cộng lại số lượng
    public void restoreStock(long productId, int quantity) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                            "UPDATE Product p SET p.stockQuantity = p.stockQuantity + :qty WHERE p.id = :id")
                    .setParameter("qty", quantity)
                    .setParameter("id", productId)
                    .executeUpdate();
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

        // đã hiểu
    //Ngừng bán sản phẩm — đặt active = false
    public void deactivate(long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery("UPDATE Product p SET p.active = false WHERE p.id = :id")
                    .setParameter("id", id)
                    .executeUpdate();
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
    // đã hiểu
    // chỉ cần biết có hay ko
    //Kiểm tra sản phẩm này đã có trong đơn hàng nào chưa
    public boolean hasOrders(long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = (Long) em.createQuery(
                            "SELECT COUNT(od) FROM OrderDetail od WHERE od.product.id = :id")
                    .setParameter("id", productId)
                    .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }
    // đã hiểu
    public void saveImage(ProductImage image) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(image);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    //đã hiểu
    public void deleteImage(long imageId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            ProductImage img = em.find(ProductImage.class, imageId);
            if (img != null) em.remove(img);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    //đã hiểu
    public ProductImage findImageById(long imageId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(ProductImage.class, imageId);
        } finally {
            em.close();
        }
    }

        //đã hiểu
    //Lấy tất cả ảnh của sản phẩm, ảnh chính hiển thị đầu tiên
    public List<ProductImage> findImagesByProductId(long productId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT pi FROM ProductImage pi WHERE pi.product.id = :id ORDER BY pi.isMain DESC",
                            ProductImage.class)
                    .setParameter("id", productId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // đã hiểu
        // đếm tất cả sản phẩm
    public long countAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(p) FROM Product p", Long.class).getSingleResult();
        } finally {
            em.close();
        }
    }

        // đã hiểu và cần xem lại
    //Lấy danh sách SP bán chạy nhất, tất cả thời gian . findTopSelling(10)
    //→ Top 10 SP bán chạy nhất từ trước đến nay
    public List<Product> findTopSelling(int limit) {

        return findTopSelling(limit, null, null);
    }

    //Lấy danh sách SP bán chạy nhất có lọc theo thời gian
    public List<Product> findTopSelling(int limit, LocalDateTime from, LocalDateTime to) {
        EntityManager em = JPAUtil.getEntityManager();
        try {

            // ── BƯỚC 1: Xây câu query động ─────────────────────
            StringBuilder jpql = new StringBuilder(
                    "SELECT od.product.id FROM OrderDetail od JOIN od.order o " +
                            "WHERE o.status <> :cancelled"); // bỏ đơn hủy

            if (from != null) jpql.append(" AND o.createdAt >= :from"); // lọc từ ngày
            if (to   != null) jpql.append(" AND o.createdAt <= :to");   // lọc đến ngày

            jpql.append(" GROUP BY od.product.id ORDER BY SUM(od.quantity) DESC");
            // nhóm theo SP, sắp xếp số lượng bán giảm dần

            // ── BƯỚC 2: Điền tham số + giới hạn số lượng ───────
            TypedQuery<Long> q = em.createQuery(jpql.toString(), Long.class);
            q.setParameter("cancelled", OrderStatus.CANCELLED);
            if (from != null) q.setParameter("from", from);
            if (to   != null) q.setParameter("to", to);
            q.setMaxResults(limit); // lấy top N

            List<Long> ids = q.getResultList();

            // ── BƯỚC 3: Không có kết quả → trả về rỗng ─────────
            if (ids.isEmpty()) return Collections.emptyList();

            // ── BƯỚC 4: Lấy Product đầy đủ theo id ─────────────
            return em.createQuery(
                            "SELECT DISTINCT p FROM Product p " +
                                    "LEFT JOIN FETCH p.images " +
                                    "LEFT JOIN FETCH p.category " +
                                    "WHERE p.id IN :ids", Product.class)
                    .setParameter("ids", ids)
                    .getResultList();

        } finally {
            em.close();
        }
    }

    // đã hiểu nhưng cần xem lại
    //Lấy số lượng đã bán của từng sản phẩm bán chạy nhất, có lọc theo thời gian
    public Map<Long, Long> findTopSoldCounts(int limit, LocalDateTime from, LocalDateTime to) {
        EntityManager em = JPAUtil.getEntityManager();
        try {

            // ── BƯỚC 1: Xây câu query động ─────────────────────
            StringBuilder jpql = new StringBuilder(
                    "SELECT od.product.id, SUM(od.quantity) " +
                            "FROM OrderDetail od JOIN od.order o " +
                            "WHERE o.status <> :cancelled");

            if (from != null) jpql.append(" AND o.createdAt >= :from"); // lọc từ ngày
            if (to   != null) jpql.append(" AND o.createdAt <= :to");   // lọc đến ngày

            jpql.append(" GROUP BY od.product.id ORDER BY SUM(od.quantity) DESC");

            // ── BƯỚC 2: Điền tham số + giới hạn ────────────────
            TypedQuery<Object[]> q = em.createQuery(jpql.toString(), Object[].class);
            q.setParameter("cancelled", OrderStatus.CANCELLED);
            if (from != null) q.setParameter("from", from);
            if (to   != null) q.setParameter("to", to);
            q.setMaxResults(limit);

            // ── BƯỚC 3: Chuyển kết quả vào Map ─────────────────
            Map<Long, Long> result = new LinkedHashMap<>();
            for (Object[] row : q.getResultList()) {
                Long productId  = (Long) row[0];           // cột 1: product_id
                Long soldCount  = ((Number) row[1]).longValue(); // cột 2: SUM(quantity)
                result.put(productId, soldCount);
            }

            return result;

        } finally {
            em.close();
        }
    }

    //đã hiểu
    private String buildWhere(List<Long> categoryIds, Long minPrice, Long maxPrice, Integer minRating, String keyword, Boolean active) {
        StringBuilder sb = new StringBuilder("WHERE 1=1");
        if (active != null) sb.append(" AND p.active = :active");
        if (categoryIds != null && !categoryIds.isEmpty()) sb.append(" AND p.category.id IN :catIds");
        if (minPrice != null) sb.append(" AND p.price >= :minPrice");
        if (maxPrice != null) sb.append(" AND p.price <= :maxPrice");
        if (minRating != null)
            sb.append(" AND (SELECT COALESCE(AVG(CAST(r.rating AS double)), 0.0) FROM Review r WHERE r.product.id = p.id) >= :minRating");

        //Nếu có lọc theo số sao thì chỉ lấy sản phẩm có điểm trung bình đánh giá >= số sao được chọn
        //COALESCE(giá_trị, giá_trị_mặc_định)
        if (keyword != null && !keyword.isEmpty())
            sb.append(" AND LOWER(p.name) LIKE :keyword");
        return sb.toString();
    }

    //Điền giá trị thật vào các tham số trong câu query
    private void setFilterParams(Query query, List<Long> categoryIds, Long minPrice, Long maxPrice, Integer minRating, String keyword, Boolean active) {

        if (active != null) query.setParameter("active", active);
        if (categoryIds != null && !categoryIds.isEmpty()) query.setParameter("catIds", categoryIds);
        if (minPrice != null) query.setParameter("minPrice", minPrice);
        if (maxPrice != null) query.setParameter("maxPrice", maxPrice);
        if (minRating != null) query.setParameter("minRating", (double) minRating);
        if (keyword != null && !keyword.isEmpty())
            query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
    }

    // Hibernate 5 HQL không cho phép subquery trong ORDER BY.
    // Với "sold" và "rating" phải dùng LEFT JOIN + GROUP BY thay thế.
    private String buildIdQuery(String where, String sortBy) {
        if (sortBy == null) sortBy = "";
        switch (sortBy) {
            case "sold":
            case "popular":
                // LEFT JOIN p.orderDetails, đếm số lượng đơn hàng
                return "SELECT p.id FROM Product p LEFT JOIN p.orderDetails od "
                        + where + " GROUP BY p.id ORDER BY COUNT(od) DESC";
            case "rating":
                // LEFT JOIN p.reviews (alias rv tránh trùng alias r trong WHERE subquery)
                return "SELECT p.id FROM Product p LEFT JOIN p.reviews rv "
                        + where + " GROUP BY p.id ORDER BY COALESCE(AVG(CAST(rv.rating AS double)), 0.0) DESC";
            default:
                return "SELECT p.id FROM Product p " + where + " " + buildOrderBy(sortBy);
        }
    }

    // đã hiểu
    private String buildOrderBy(String sortBy) {
        if (sortBy == null) return "ORDER BY p.createdAt DESC";
        switch (sortBy) {
            case "newest":
                return "ORDER BY p.createdAt DESC";
            case "price_asc":
            case "price-asc":
                return "ORDER BY p.price ASC";
            case "price_desc":
            case "price-desc":
                return "ORDER BY p.price DESC";
            case "name":
                return "ORDER BY p.name ASC";
            default:
                return "ORDER BY p.createdAt DESC";
        }
    }
    /*
     * case "newest"     → mới nhất trước
     * case "price_asc"  → giá tăng dần
     * case "price_desc" → giá giảm dần
     * case "rating"     → điểm đánh giá cao nhất
     * case "sold"       → bán chạy nhất
     * case "name"       → theo tên A→Z
     * default           → mới nhất (mặc định)*/
}
