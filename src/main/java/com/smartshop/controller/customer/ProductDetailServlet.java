package com.smartshop.controller.customer;

import com.smartshop.dao.impl.ProductDAOImpl;
import com.smartshop.dao.impl.ReviewDAOImpl;
import com.smartshop.dao.interfaces.ProductDAO;
import com.smartshop.dao.interfaces.ReviewDAO;
import com.smartshop.entity.Product;
import com.smartshop.entity.Review;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Optional;

@WebServlet("/product")
public class ProductDetailServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAOImpl();
    private final ReviewDAO  reviewDAO  = new ReviewDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ── Lấy ID từ URL ─────────────────────────────────────────────
        String idParam = req.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/products");
            return;
        }

        long productId;
        try {
            productId = Long.parseLong(idParam);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/products");
            return;
        }

        // ── Lấy sản phẩm ──────────────────────────────────────────────
        Optional<Product> opt = productDAO.findByIdWithDetails(productId);
        if (opt.isEmpty()) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        Product product = opt.get();

        // ── Đánh giá ──────────────────────────────────────────────────
        List<Review> reviews     = reviewDAO.findByProductId(productId);
        double       avgRating   = reviewDAO.getAvgRating(productId);
        long         totalReviews = reviews.size();

        // Tính phần trăm từng mức sao
        long[] starCount = new long[6]; // index 1–5
        for (Review r : reviews) starCount[r.getRating()]++;
        int pct5 = pct(starCount[5], totalReviews);
        int pct4 = pct(starCount[4], totalReviews);
        int pct3 = pct(starCount[3], totalReviews);
        int pct2 = pct(starCount[2], totalReviews);
        int pct1 = pct(starCount[1], totalReviews);

        // ── Sản phẩm liên quan ────────────────────────────────────────
        List<Product> relatedProducts = (product.getCategory() != null)
                ? productDAO.findRelated(product.getCategory().getId(), productId, 4)
                : List.of();

        // ── Truyền vào request ────────────────────────────────────────
        req.setAttribute("product",         product);
        req.setAttribute("reviews",         reviews);
        req.setAttribute("avgRating",       avgRating);
        req.setAttribute("totalReviews",    totalReviews);
        req.setAttribute("pct5",            pct5);
        req.setAttribute("pct4",            pct4);
        req.setAttribute("pct3",            pct3);
        req.setAttribute("pct2",            pct2);
        req.setAttribute("pct1",            pct1);
        req.setAttribute("relatedProducts", relatedProducts);

        req.getRequestDispatcher("/WEB-INF/views/customer/product-detail.jsp").forward(req, resp);
    }

    private int pct(long count, long total) {
        return total == 0 ? 0 : (int) Math.round(count * 100.0 / total);
    }
}
