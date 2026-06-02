package com.smartshop.dao.interfaces;

import com.smartshop.entity.Category;
import java.util.List;

public interface CategoryDAO {

    List<Category> findAll();
    Category findById(long id);
    void save(Category category);
    void update(Category category);
    void deleteById(long id);
    boolean hasProducts(long categoryId);
}
