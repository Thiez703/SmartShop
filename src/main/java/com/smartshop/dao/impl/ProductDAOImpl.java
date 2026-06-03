package com.smartshop.dao.impl;

import com.smartshop.dao.interfaces.ProductDAO;
import com.smartshop.entity.Product;
import com.smartshop.entity.ProductImage;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.persistence.Query;
import javax.persistence.TypedQuery;
import java.util.*;
import java.util.stream.Collectors;

public class ProductDAOImpl implements ProductDAO {

    @Override
    public List<Product> findFiltered(Long categoryId, Long minPrice, Long maxPrice,
                                      Integer minRating, String sortBy, String keyword,
                                      int page, int pageSize) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where   = buildWhere(categoryId, minPrice, maxPrice, minRating, keyword);
            String orderBy = buildOrderBy(sortBy);

            TypedQuery<Long> idQuery = em.createQuery(
                    "SELECT p.id FROM Product p " + where + " " + orderBy, Long.class);
            setFilterParams(idQuery, categoryId, minPrice, maxPrice, minRating, keyword);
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

    @Override
    public long countFiltered(Long categoryId, Long minPrice, Long maxPrice,
                              Integer minRating, String keyword) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(categoryId, minPrice, maxPrice, minRating, keyword);
            TypedQuery<Long> q = em.createQuery(
                    "SELECT COUNT(p) FROM Product p " + where, Long.class);
            setFilterParams(q, categoryId, minPrice, maxPrice, minRating, keyword);
            return q.getSingleResult();
        } finally {
            em.close();
        }
    }

    @Override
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

    @Override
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

    // ── Admin CRUD ────────────────────────────────────────────────────

    @Override
    public Product findById(long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Product.class, id);
        } finally {
            em.close();
        }
    }

    @Override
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

    @Override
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

    @Override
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

    @Override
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

    @Override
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

    // ── ProductImage ──────────────────────────────────────────────────

    @Override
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

    @Override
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

    @Override
    public ProductImage findImageById(long imageId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(ProductImage.class, imageId);
        } finally {
            em.close();
        }
    }

    @Override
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

    @Override
    public long countAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(p) FROM Product p", Long.class).getSingleResult();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> findTopSelling(int limit) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            // JPQL join OrderDetail, group by product, order by sum of quantity
            List<Long> ids = em.createQuery(
                    "SELECT od.product.id FROM OrderDetail od " +
                    "GROUP BY od.product.id " +
                    "ORDER BY SUM(od.quantity) DESC", Long.class)
                    .setMaxResults(limit)
                    .getResultList();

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

    // ── Helpers ───────────────────────────────────────────────────────

    private String buildWhere(Long categoryId, Long minPrice, Long maxPrice,
                              Integer minRating, String keyword) {
        StringBuilder sb = new StringBuilder("WHERE p.active = true");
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
                                 Long maxPrice, Integer minRating, String keyword) {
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
