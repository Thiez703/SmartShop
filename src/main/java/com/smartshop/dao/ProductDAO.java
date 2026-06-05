package com.smartshop.dao;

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

    /** Dùng cho customer-facing (luôn lọc active = true). */
    public List<Product> findFiltered(Long categoryId, Long minPrice, Long maxPrice,
                                      Integer minRating, String sortBy, String keyword,
                                      int page, int pageSize) {
        return findFiltered(categoryId, minPrice, maxPrice, minRating, sortBy, keyword,
                            page, pageSize, Boolean.TRUE);
    }

    /** Dùng cho admin — active: true/false/null (= tất cả). */
    public List<Product> findFiltered(Long categoryId, Long minPrice, Long maxPrice,
                                      Integer minRating, String sortBy, String keyword,
                                      int page, int pageSize, Boolean active) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where   = buildWhere(categoryId, minPrice, maxPrice, minRating, keyword, active);
            String orderBy = buildOrderBy(sortBy);

            TypedQuery<Long> idQuery = em.createQuery(
                    "SELECT p.id FROM Product p " + where + " " + orderBy, Long.class);
            setFilterParams(idQuery, categoryId, minPrice, maxPrice, minRating, keyword, active);
            idQuery.setFirstResult((page - 1) * pageSize);
            idQuery.setMaxResults(pageSize);
            List<Long> ids = idQuery.getResultList();

            if (ids.isEmpty()) return Collections.emptyList();

            List<Product> products = em.createQuery(
                    "SELECT DISTINCT p FROM Product p " +
                    "JOIN FETCH p.category " +
                    "LEFT JOIN FETCH p.images " +
                    "WHERE p.id IN :ids",
                    Product.class)
                    .setParameter("ids", ids)
                    .getResultList();

            Map<Long, Product> map = products.stream()
                    .collect(Collectors.toMap(Product::getId, p -> p));
            return ids.stream().map(map::get).filter(Objects::nonNull).collect(Collectors.toList());

        } finally {
            em.close();
        }
    }

    /** Dùng cho customer-facing (luôn lọc active = true). */
    public long countFiltered(Long categoryId, Long minPrice, Long maxPrice,
                              Integer minRating, String keyword) {
        return countFiltered(categoryId, minPrice, maxPrice, minRating, keyword, Boolean.TRUE);
    }

    /** Dùng cho admin — active: true/false/null (= tất cả). */
    public long countFiltered(Long categoryId, Long minPrice, Long maxPrice,
                              Integer minRating, String keyword, Boolean active) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(categoryId, minPrice, maxPrice, minRating, keyword, active);
            TypedQuery<Long> q = em.createQuery(
                    "SELECT COUNT(p) FROM Product p " + where, Long.class);
            setFilterParams(q, categoryId, minPrice, maxPrice, minRating, keyword, active);
            return q.getSingleResult();
        } finally {
            em.close();
        }
    }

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
            return result.stream().findFirst();
        } finally {
            em.close();
        }
    }

    public List<Product> findRelated(Long categoryId, Long excludeId, int limit) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Long> ids = em.createQuery(
                    "SELECT p.id FROM Product p " +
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

    public Product findById(long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Product.class, id);
        } finally {
            em.close();
        }
    }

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

    public void deactivate(long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery("UPDATE Product p SET p.active = false WHERE p.id = :id")
              .setParameter("id", id).executeUpdate();
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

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

    public ProductImage findImageById(long imageId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(ProductImage.class, imageId);
        } finally {
            em.close();
        }
    }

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

    public long countAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(p) FROM Product p", Long.class).getSingleResult();
        } finally {
            em.close();
        }
    }

    public List<Product> findTopSelling(int limit) {
        return findTopSelling(limit, null, null);
    }

    public List<Product> findTopSelling(int limit, LocalDateTime from, LocalDateTime to) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            StringBuilder jpql = new StringBuilder(
                    "SELECT od.product.id FROM OrderDetail od JOIN od.order o " +
                    "WHERE o.status <> :cancelled");
            if (from != null) jpql.append(" AND o.createdAt >= :from");
            if (to   != null) jpql.append(" AND o.createdAt <= :to");
            jpql.append(" GROUP BY od.product.id ORDER BY SUM(od.quantity) DESC");

            TypedQuery<Long> q = em.createQuery(jpql.toString(), Long.class);
            q.setParameter("cancelled", OrderStatus.CANCELLED);
            if (from != null) q.setParameter("from", from);
            if (to   != null) q.setParameter("to", to);
            q.setMaxResults(limit);
            List<Long> ids = q.getResultList();

            if (ids.isEmpty()) return Collections.emptyList();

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

    public Map<Long, Long> findTopSoldCounts(int limit, LocalDateTime from, LocalDateTime to) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            StringBuilder jpql = new StringBuilder(
                    "SELECT od.product.id, SUM(od.quantity) FROM OrderDetail od JOIN od.order o " +
                    "WHERE o.status <> :cancelled");
            if (from != null) jpql.append(" AND o.createdAt >= :from");
            if (to   != null) jpql.append(" AND o.createdAt <= :to");
            jpql.append(" GROUP BY od.product.id ORDER BY SUM(od.quantity) DESC");

            TypedQuery<Object[]> q = em.createQuery(jpql.toString(), Object[].class);
            q.setParameter("cancelled", OrderStatus.CANCELLED);
            if (from != null) q.setParameter("from", from);
            if (to   != null) q.setParameter("to", to);
            q.setMaxResults(limit);

            Map<Long, Long> result = new LinkedHashMap<>();
            for (Object[] row : q.getResultList()) {
                result.put((Long) row[0], ((Number) row[1]).longValue());
            }
            return result;
        } finally {
            em.close();
        }
    }

    private String buildWhere(Long categoryId, Long minPrice, Long maxPrice,
                              Integer minRating, String keyword, Boolean active) {
        StringBuilder sb = new StringBuilder("WHERE 1=1");
        if (active     != null) sb.append(" AND p.active = :active");
        if (categoryId != null) sb.append(" AND p.category.id = :catId");
        if (minPrice   != null) sb.append(" AND p.price >= :minPrice");
        if (maxPrice   != null) sb.append(" AND p.price <= :maxPrice");
        if (minRating  != null)
            sb.append(" AND (SELECT COALESCE(AVG(CAST(r.rating AS double)), 0.0) FROM Review r WHERE r.product.id = p.id) >= :minRating");
        if (keyword    != null && !keyword.isEmpty())
            sb.append(" AND LOWER(p.name) LIKE :keyword");
        return sb.toString();
    }

    private void setFilterParams(Query query, Long categoryId, Long minPrice,
                                 Long maxPrice, Integer minRating, String keyword, Boolean active) {
        if (active     != null) query.setParameter("active", active);
        if (categoryId != null) query.setParameter("catId", categoryId);
        if (minPrice   != null) query.setParameter("minPrice", minPrice);
        if (maxPrice   != null) query.setParameter("maxPrice", maxPrice);
        if (minRating  != null) query.setParameter("minRating", (double) minRating);
        if (keyword    != null && !keyword.isEmpty())
            query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
    }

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
            case "rating":
                return "ORDER BY (SELECT COALESCE(AVG(CAST(r.rating AS double)), 0.0) " +
                       "FROM Review r WHERE r.product.id = p.id) DESC";
            case "sold":
            case "popular":
                return "ORDER BY (SELECT COUNT(od) FROM OrderDetail od " +
                       "WHERE od.product.id = p.id) DESC";
            case "name":
                return "ORDER BY p.name ASC";
            default:
                return "ORDER BY p.createdAt DESC";
        }
    }
}
