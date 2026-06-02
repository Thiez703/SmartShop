package com.smartshop.dao.interfaces;

import com.smartshop.entity.User;
import java.util.List;
import java.util.Optional;

public interface UserDAO {
    
    Optional<User> findById(Long id);
    
    Optional<User> findByUsername(String username);
    
    Optional<User> findByEmail(String email);
    
    void save(User user);
    
    void update(User user);

    // ── Admin Methods ───────────────────────────────────────────────

    List<User> findAll(int page, int pageSize);

    long countAll();

    void updateStatus(Long id, boolean active);

    List<User> findAdmins();
}
