package com.smartshop.dao.interfaces;

import com.smartshop.entity.Category;
import java.util.List;

public interface CategoryDAO {

    List<Category> findAll();
}
