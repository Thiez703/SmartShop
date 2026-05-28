package com.smartshop.dao.impl;

import com.smartshop.dao.interfaces.ProductDAO;
import com.smartshop.entity.Product;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.persistence.Query;
import javax.persistence.TypedQuery;
import java.math.BigDecimal;
import java.util.*;
import java.util.stream.Collectors;

public class ProductDAOImpl implements ProductDAO {

    @Override
    public List<Product> findFiltered(Long categoryId, BigDecimal minPrice, BigDecimal maxPrice,
                                      Integer minRating, String sortBy, int page, int pageSize) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where   = buildWhere(categoryId, minPrice, maxPrice, minRating);
            String orderBy = buildOrderBy(sortBy);

            // Bước 1: lấy ID có phân trang (tránh in-memory pagination của Hibernate)
            TypedQuery<Long> idQuery = em.createQuery(
                    "SELECT p.id FROM Product p " + where + " " + orderBy, Long.class);
            setFilterParams(idQuery, categoryId, minPrice, maxPrice, minRating);
            idQuery.setFirstResult((page - 1) * pageSize);
            idQuery.setMaxResults(pageSize);
            List<Long> ids = idQuery.getResultList();

            if (ids.isEmpty()) return Collections.emptyList();

            // Bước 2: fetch đầy đủ Product + Images + Category theo IDs
            List<Product> products = em.createQuery(
                    "SELECT DISTINCT p FROM Product p " +
                    "JOIN FETCH p.category " +
                    "LEFT JOIN FETCH p.images " +
                    "WHERE p.id IN :ids",
                    Product.class)
                    .setParameter("ids", ids)
                    .getResultList();

            // Giữ lại thứ tự theo sort gốc
            Map<Long, Product> map = products.stream()
                    .collect(Collectors.toMap(Product::getId, p -> p));
            return ids.stream().map(map::get).filter(Objects::nonNull).collect(Collectors.toList());

        } finally {
            em.close();
        }
    }

    @Override
    public long countFiltered(Long categoryId, BigDecimal minPrice, BigDecimal maxPrice, Integer minRating) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(categoryId, minPrice, maxPrice, minRating);
            TypedQuery<Long> q = em.createQuery(
                    "SELECT COUNT(p) FROM Product p " + where, Long.class);
            setFilterParams(q, categoryId, minPrice, maxPrice, minRating);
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
            // Bước 1: lấy IDs liên quan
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

    // ── Helpers ──────────────────────────────────────────────────────

    private String buildWhere(Long categoryId, BigDecimal minPrice, BigDecimal maxPrice, Integer minRating) {
        StringBuilder sb = new StringBuilder("WHERE p.active = true");
        if (categoryId != null) sb.append(" AND p.category.id = :catId");
        if (minPrice   != null) sb.append(" AND p.price >= :minPrice");
        if (maxPrice   != null) sb.append(" AND p.price <= :maxPrice");
        if (minRating  != null)
            sb.append(" AND (SELECT COALESCE(AVG(CAST(r.rating AS double)), 0.0) FROM Review r WHERE r.product.id = p.id) >= :minRating");
        return sb.toString();
    }

    private void setFilterParams(Query query, Long categoryId, BigDecimal minPrice,
                                 BigDecimal maxPrice, Integer minRating) {
        if (categoryId != null) query.setParameter("catId", categoryId);
        if (minPrice   != null) query.setParameter("minPrice", minPrice);
        if (maxPrice   != null) query.setParameter("maxPrice", maxPrice);
        if (minRating  != null) query.setParameter("minRating", (double) minRating);
    }

    private String buildOrderBy(String sortBy) {
        if (sortBy == null) return "ORDER BY p.createdAt DESC";
        switch (sortBy) {
            case "price-asc":  return "ORDER BY p.price ASC";
            case "price-desc": return "ORDER BY p.price DESC";
            case "name":       return "ORDER BY p.name ASC";
            default:           return "ORDER BY p.createdAt DESC";
        }
    }
}
