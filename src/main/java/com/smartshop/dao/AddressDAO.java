package com.smartshop.dao;

import com.smartshop.entity.Address;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;

public class AddressDAO {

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

    public Address save(Address address) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            address.setUser(em.getReference(User.class, address.getUser().getId()));
            em.persist(address);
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
