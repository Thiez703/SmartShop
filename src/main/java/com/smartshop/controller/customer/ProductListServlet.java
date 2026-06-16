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
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@WebServlet("/products")
public class ProductListServlet extends HttpServlet {

    private static final int PAGE_SIZE = 12;

    private final ProductDAO  productDAO  = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final ReviewDAO   reviewDAO   = new ReviewDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ── Đọc tham số lọc từ URL ──────────────────────────────────
        List<Long> categoryIds = parseLongList(req.getParameterValues("categoryId"));
        Long       minPrice    = parseLong(req.getParameter("minPrice"));
        Long       maxPrice    = parseLong(req.getParameter("maxPrice"));
        Integer    minRating   = parseInteger(req.getParameter("minRating"));
        String     sortBy      = req.getParameter("sortBy");
        String     keyword     = req.getParameter("keyword");
        int        page        = parsePageNumber(req.getParameter("page"));

        // ── Truy vấn qua DAO ─────────────────────────────────────────
        List<Product> products      = productDAO.findFiltered(categoryIds, minPrice, maxPrice, minRating, sortBy, keyword, page, PAGE_SIZE);
        long          totalElements = productDAO.countFiltered(categoryIds, minPrice, maxPrice, minRating, keyword);
        int           totalPages    = (int) Math.ceil((double) totalElements / PAGE_SIZE);

        // ── Rating (batch, tránh N+1) ────────────────────────────────
        List<Long> productIds = products.stream().map(Product::getId).collect(Collectors.toList());
        Map<Long, Double> avgRatingMap = reviewDAO.getAvgRatingBatch(productIds);

        // ── Truyền vào request ───────────────────────────────────────
        req.setAttribute("products",           products);
        req.setAttribute("avgRatingMap",       avgRatingMap);
        req.setAttribute("categories",         categoryDAO.findAll());
        req.setAttribute("totalElements",      totalElements);
        req.setAttribute("currentPage",        page);
        req.setAttribute("totalPages",         totalPages);
        req.setAttribute("selectedCategoryIds", categoryIds);
        req.setAttribute("minPrice",           minPrice);
        req.setAttribute("maxPrice",           maxPrice);
        req.setAttribute("minRating",          minRating);
        req.setAttribute("sortBy",             sortBy);
        req.setAttribute("keyword",            keyword);

        req.getRequestDispatcher("/WEB-INF/views/customer/product/product-list.jsp").forward(req, resp);
    }

    // ── Helpers parse tham số ────────────────────────────────────────

    private List<Long> parseLongList(String[] values) {
        if (values == null || values.length == 0) return null;
        List<Long> result = new ArrayList<>();
        for (String v : values) {
            try { if (v != null && !v.isEmpty()) result.add(Long.parseLong(v)); }
            catch (NumberFormatException ignored) {}
        }
        return result.isEmpty() ? null : result;
    }

    private Long parseLong(String s) {
        try { return (s != null && !s.isEmpty()) ? Long.parseLong(s) : null; }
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
