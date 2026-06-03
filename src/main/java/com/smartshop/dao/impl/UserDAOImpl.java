package com.smartshop.dao.impl;

import com.smartshop.dao.interfaces.UserDAO;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class UserDAOImpl implements UserDAO {

    /**
     *  Tìm kiếm người dùng theo ID
     * @param id
     * @return trả ve user hoặc Optional.empty() nếu không tìm thấy
     */
    @Override
    public Optional<User> findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            User user = em.find(User.class, id);
            return Optional.ofNullable(user);
        } finally {
            em.close();
        }
    }

    @Override
    public Optional<User> findByUsername(String username) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String jpql = "SELECT u FROM User u WHERE u.username = :username";
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            query.setParameter("username", username);
            return query.getResultList().stream().findFirst();
        } finally {
            em.close();
        }
    }

    @Override
    public Optional<User> findByEmail(String email) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String jpql = "SELECT u FROM User u WHERE u.email = :email";
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            query.setParameter("email", email);
            return query.getResultList().stream().findFirst();
        } finally {
            em.close();
        }
    }

    @Override
    public void save(User user) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(user);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public void update(User user) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(user);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public List<User> findAll(int page, int pageSize) {
        return findAll(null, null, null, page, pageSize);
    }

    @Override
    public List<User> findAll(String keyword, Boolean isAdmin, Boolean isActive, int page, int pageSize) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(keyword, isAdmin, isActive);
            TypedQuery<User> query = em.createQuery(
                    "SELECT u FROM User u " + where + " ORDER BY u.createdAt DESC", User.class);
            bindParams(query, keyword, isAdmin, isActive);
            query.setFirstResult((page - 1) * pageSize);
            query.setMaxResults(pageSize);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public long countAll() {
        return countAll(null, null, null);
    }

    @Override
    public long countAll(String keyword, Boolean isAdmin, Boolean isActive) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String where = buildWhere(keyword, isAdmin, isActive);
            TypedQuery<Long> query = em.createQuery(
                    "SELECT COUNT(u) FROM User u " + where, Long.class);
            bindParams(query, keyword, isAdmin, isActive);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    private String buildWhere(String keyword, Boolean isAdmin, Boolean isActive) {
        List<String> conds = new ArrayList<>();
        if (keyword != null && !keyword.isEmpty())
            conds.add("(LOWER(u.username) LIKE :kw OR LOWER(u.email) LIKE :kw)");
        if (isAdmin != null)
            conds.add("u.isAdmin = :isAdmin");
        if (isActive != null)
            conds.add("u.active = :isActive");
        return conds.isEmpty() ? "" : "WHERE " + String.join(" AND ", conds);
    }

    private void bindParams(TypedQuery<?> query, String keyword, Boolean isAdmin, Boolean isActive) {
        if (keyword != null && !keyword.isEmpty())
            query.setParameter("kw", "%" + keyword.toLowerCase() + "%");
        if (isAdmin != null)
            query.setParameter("isAdmin", isAdmin);
        if (isActive != null)
            query.setParameter("isActive", isActive);
    }

    @Override
    public List<User> findAdmins() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT u FROM User u WHERE u.isAdmin = true AND u.active = true",
                    User.class).getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public void updateStatus(Long id, boolean active) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            User user = em.find(User.class, id);
            if (user != null) {
                user.setActive(active);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }
}
