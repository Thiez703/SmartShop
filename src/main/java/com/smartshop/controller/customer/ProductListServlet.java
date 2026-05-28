package com.smartshop.controller.customer;

import com.smartshop.dao.impl.CategoryDAOImpl;
import com.smartshop.dao.impl.ProductDAOImpl;
import com.smartshop.dao.interfaces.CategoryDAO;
import com.smartshop.dao.interfaces.ProductDAO;
import com.smartshop.entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/products")
public class ProductListServlet extends HttpServlet {

    private static final int PAGE_SIZE = 12;

    private final ProductDAO  productDAO  = new ProductDAOImpl();
    private final CategoryDAO categoryDAO = new CategoryDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ── Đọc tham số lọc từ URL ──────────────────────────────────
        Long       categoryId = parseLong(req.getParameter("categoryId"));
        BigDecimal minPrice   = parseBigDecimal(req.getParameter("minPrice"));
        BigDecimal maxPrice   = parseBigDecimal(req.getParameter("maxPrice"));
        Integer    minRating  = parseInteger(req.getParameter("minRating"));
        String     sortBy     = req.getParameter("sortBy");
        int        page       = parsePageNumber(req.getParameter("page"));

        // ── Truy vấn qua DAO ─────────────────────────────────────────
        List<Product> products     = productDAO.findFiltered(categoryId, minPrice, maxPrice, minRating, sortBy, page, PAGE_SIZE);
        long          totalElements = productDAO.countFiltered(categoryId, minPrice, maxPrice, minRating);
        int           totalPages   = (int) Math.ceil((double) totalElements / PAGE_SIZE);

        // ── Truyền vào request ───────────────────────────────────────
        req.setAttribute("products",          products);
        req.setAttribute("categories",        categoryDAO.findAll());
        req.setAttribute("totalElements",     totalElements);
        req.setAttribute("currentPage",       page);
        req.setAttribute("totalPages",        totalPages);
        req.setAttribute("selectedCategoryId", categoryId);
        req.setAttribute("minPrice",          minPrice);
        req.setAttribute("maxPrice",          maxPrice);
        req.setAttribute("minRating",         minRating);
        req.setAttribute("sortBy",            sortBy);

        req.getRequestDispatcher("/WEB-INF/views/customer/product-list.jsp").forward(req, resp);
    }

    // ── Helpers parse tham số ────────────────────────────────────────

    private Long parseLong(String s) {
        try { return (s != null && !s.isEmpty()) ? Long.parseLong(s) : null; }
        catch (NumberFormatException e) { return null; }
    }

    private BigDecimal parseBigDecimal(String s) {
        try { return (s != null && !s.isEmpty()) ? new BigDecimal(s) : null; }
        catch (NumberFormatException e) { return null; }
    }

    private Integer parseInteger(String s) {
        try { return (s != null && !s.isEmpty()) ? Integer.parseInt(s) : null; }
        catch (NumberFormatException e) { return null; }
    }

    private int parsePageNumber(String s) {
        try {
            int p = (s != null && !s.isEmpty()) ? Integer.parseInt(s) : 1;
            return p < 1 ? 1 : p;
        } catch (NumberFormatException e) { return 1; }
    }
}
