package com.smartshop.dao.interfaces;

import com.smartshop.entity.User;
import java.util.Optional;

public interface UserDAO {
    
    Optional<User> findById(Long id);
    
    Optional<User> findByUsername(String username);
    
    Optional<User> findByEmail(String email);
    
    void save(User user);
    
    void update(User user);
}
