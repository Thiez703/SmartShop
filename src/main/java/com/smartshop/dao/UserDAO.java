package com.smartshop.dao;
// ĐÃ ĐỌC
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class UserDAO {

    /** Đã hiểu
     * ofNullable(user) sẽ trả về một Optional chứa user nếu user không null, hoặc một Optional rỗng nếu user là null.
     * Điều này giúp tránh NullPointerException khi truy cập vào user sau này.
     */
    public Optional<User> findById(Long id) {

        //Lấy một EntityManager từ pool để dùng cho thao tác DB
        EntityManager em = JPAUtil.getEntityManager();
        try {
            User user = em.find(User.class, id);
            return Optional.ofNullable(user);
        } finally {
            em.close();
        }
    }

    //đã hiểu
    public Optional<User> findByEmail(String email) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String jpql = "SELECT u FROM User u WHERE u.email = :email";
            TypedQuery<User> query = em.createQuery(jpql, User.class); // Tạo 1 câu truy vấn từ chuỗi jpql và trả về user
            query.setParameter("email", email);
            return query.getResultList().stream().findFirst();
        } finally {
            em.close();
        }
    }
    //đã hiểu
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
    //đã hiểu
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
    //Đã hểu
    public List<User> findAll(int page, int pageSize) {
        return findAll(null, null, null, page, pageSize);
    }
    //đã hểu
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
    //đã hiểu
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

    //đã hiểu
    private String buildWhere(String keyword, Boolean isAdmin, Boolean isActive) {
        List<String> conditions = new ArrayList<>();

        if (keyword != null && !keyword.isEmpty())
            conditions.add("LOWER(u.email) LIKE :keyWord"); // tìm kiếm email ko phan biệt hoa thường

        if (isAdmin != null)
            conditions.add("u.isAdmin = :isAdmin");

        if (isActive != null)
            conditions.add("u.active = :isActive");

        return conditions.isEmpty() ? "" : "WHERE " + String.join(" AND ", conditions);
    }                                    //String.join() là hàm ghép các phần tử trong danh sách lại với
                                        // nhau bằng một ký tự phân cách


    //Hàm dùng để gán giá trị thật vào các tham số.
    // đã hiểu
    private void bindParams(TypedQuery<?> query, String keyword, Boolean isAdmin, Boolean isActive) {
        if (keyword != null && !keyword.isEmpty())
            query.setParameter("keyWord", "%" + keyword.toLowerCase() + "%");

        if (isAdmin != null)
            query.setParameter("isAdmin", isAdmin);

        if (isActive != null)
            query.setParameter("isActive", isActive);
    }

    // đã hiểu
    public long countCustomers() {
        return countAll(null, false, null);
    }
//đã hiểu
    public long countNewCustomersThisMonth() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            LocalDateTime firstDay = LocalDateTime.now()
                    .withDayOfMonth(1).withHour(0).withMinute(0).withSecond(0).withNano(0);
            return em.createQuery(
                    "SELECT COUNT(u) FROM User u WHERE u.isAdmin = false AND u.createdAt >= :startDate",
                    Long.class)
                    .setParameter("startDate", firstDay)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    //Đếm số lượng user khác nhau đã có ít nhất 1 đơn hàng
    //Đã hiểu
    public long countCustomersWithOrders() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT COUNT(DISTINCT o.user.id) FROM Order o",
                    Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
// đã hiểu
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
//đã hiểu
    public void updateInfo(Long id, String fullname, String email, boolean isAdmin) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "UPDATE User u SET u.fullname = :fullname, u.email = :email, u.isAdmin = :isAdmin " +
                    "WHERE u.id = :id")
                    .setParameter("fullname", fullname)
                    .setParameter("email", email)
                    .setParameter("isAdmin", isAdmin)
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
//đã hiểu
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
