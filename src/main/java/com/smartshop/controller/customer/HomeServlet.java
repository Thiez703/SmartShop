package com.smartshop.controller.customer;

import com.smartshop.dao.CategoryDAO;
import com.smartshop.dao.ProductDAO;
import com.smartshop.dao.ReviewDAO;
import com.smartshop.entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    private static final int FEATURED_SIZE  = 8;
    private static final int SALE_SIZE      = 4;

    private final ProductDAO  productDAO  = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final ReviewDAO   reviewDAO   = new ReviewDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 8 sản phẩm nổi bật (mới nhất)
        List<Product> products = productDAO.findFiltered(
                null, null, null, null, "newest", null, 1, FEATURED_SIZE);

        // 4 sản phẩm flash sale (mới nhất — chưa có trường sale riêng)
        List<Product> saleProducts = productDAO.findFiltered(
                null, null, null, null, "newest", null, 1, SALE_SIZE);

        long totalElements = productDAO.countFiltered(null, null, null, null, null);
        int  totalPages    = (int) Math.ceil((double) totalElements / FEATURED_SIZE);

        List<Long> productIds = products.stream().map(Product::getId).collect(Collectors.toList());
        Map<Long, Double> avgRatingMap = reviewDAO.getAvgRatingBatch(productIds);

        req.setAttribute("products",      products);
        req.setAttribute("saleProducts",  saleProducts);
        req.setAttribute("avgRatingMap",  avgRatingMap);
        req.setAttribute("categories",    categoryDAO.findAll());
        req.setAttribute("currentPage",   1);
        req.setAttribute("totalPages",    totalPages);

        req.getRequestDispatcher("/WEB-INF/views/customer/home/home.jsp").forward(req, resp);
    }
}
