package com.smartshop.dao;

import com.smartshop.entity.Address;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;
import java.util.Optional;

public class AddressDAO {

    public Optional<Address> findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Address address = em.find(Address.class, id);
            return Optional.ofNullable(address);
        } finally {
            em.close();
        }
    }
    
    public List<Address> findByUserId(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT a FROM Address a WHERE a.user.id = :uid ORDER BY a.isDefault DESC",
                    Address.class)
                    .setParameter("uid", userId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // đã hiểu
    public void deleteById(Long addressId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            em.createQuery("DELETE FROM Address a WHERE a.id = :id AND a.user.id = :uid")
                    .setParameter("id", addressId)
                    .setParameter("uid", userId)
                    .executeUpdate();

            em.getTransaction().commit();

        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }


    // set địa chỉ mặc định cho user
    //nếu mà user bấm vô nút đổi địa chỉ mặc định á thì hàm này sẽ set tất cả là false hết
    // sau đó sẽ sửa lại địa chỉ mặt định
    //đã hiểu
    public void setDefault(Long addressId, Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            em.createQuery("UPDATE Address a SET a.isDefault = false WHERE a.user.id = :uid")
                    .setParameter("uid", userId).executeUpdate();

            em.createQuery("UPDATE Address a SET a.isDefault = true WHERE a.id = :id AND a.user.id = :uid")
                    .setParameter("id", addressId)
                    .setParameter("uid", userId).executeUpdate();
            em.getTransaction().commit();

        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

        // đã hieeur
    public Address save(Address address) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            address.setUser(em.getReference(User.class, address.getUser().getId()));
            em.persist(address); // các trường khác đã nam ben trong roi
            em.getTransaction().commit();
            return address;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
