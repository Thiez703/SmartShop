package com.smartshop.dao;
// Đã đọc
import com.smartshop.entity.Category;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;

public class CategoryDAO {

        // đã hiểu
    public List<Category> findAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT c FROM Category c ORDER BY c.name ASC", Category.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public Category findById(long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Category.class, id);
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public void save(Category category) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(category);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public void update(Category category) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(category);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public void deleteById(long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Category c = em.find(Category.class, id);
            if (c != null) em.remove(c);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

 // Kiểm tra danh mục có sản phẩm không
    public boolean hasProducts(long categoryId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = (Long) em.createQuery(
                "SELECT COUNT(p) FROM Product p WHERE p.category.id = :id")
                .setParameter("id", categoryId)
                .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }
}
