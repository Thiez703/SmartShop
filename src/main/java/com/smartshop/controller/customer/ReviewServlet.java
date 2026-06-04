package com.smartshop.controller.customer;

import com.smartshop.dao.ReviewDAO;
import com.smartshop.entity.Order;
import com.smartshop.entity.Product;
import com.smartshop.entity.Review;
import com.smartshop.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/review")
public class ReviewServlet extends HttpServlet {

    private final ReviewDAO reviewDAO = new ReviewDAO();

    /** GET: hiển thị form đánh giá, truyền orderId + productId qua query param */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Long orderId   = parseLong(req.getParameter("orderId"));
        Long productId = parseLong(req.getParameter("productId"));

        if (orderId != null && productId != null) {
            Optional<Review> existing = reviewDAO.findByOrderAndProduct(orderId, productId);
            existing.ifPresent(r -> req.setAttribute("existingReview", r));
        }

        // Flash error từ redirect sau POST validate thất bại
        javax.servlet.http.HttpSession session = req.getSession(false);
        if (session != null) {
            String err = (String) session.getAttribute("reviewError");
            if (err != null) {
                req.setAttribute("errorMsg", err);
                session.removeAttribute("reviewError");
            }
        }

        req.getRequestDispatcher("/WEB-INF/views/customer/review.jsp").forward(req, resp);
    }

    /** POST: lưu hoặc cập nhật đánh giá */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        Long    orderId   = parseLong(req.getParameter("orderId"));
        Long    productId = parseLong(req.getParameter("productId"));
        Integer rating    = parseInteger(req.getParameter("rating"));
        String  comment   = req.getParameter("comment");

        if (orderId == null || productId == null) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        if (rating == null || rating < 1 || rating > 5) {
            req.getSession(false).setAttribute("reviewError", "Vui lòng chọn số sao đánh giá.");
            resp.sendRedirect(req.getContextPath() + "/review?orderId=" + orderId + "&productId=" + productId);
            return;
        }

        if (comment == null || comment.trim().length() < 20) {
            req.getSession(false).setAttribute("reviewError", "Nhận xét phải có ít nhất 20 ký tự.");
            resp.sendRedirect(req.getContextPath() + "/review?orderId=" + orderId + "&productId=" + productId);
            return;
        }

        Optional<Review> existing = reviewDAO.findByOrderAndProduct(orderId, productId);

        if (existing.isPresent()) {
            // Cập nhật review — tự động set updated_at trong DAO
            Review r = existing.get();
            r.setRating(rating);
            r.setComment(comment);
            reviewDAO.update(r);
        } else {
            // Kiểm tra lần nữa để tránh race condition
            if (!reviewDAO.hasReviewed(orderId, productId)) {
                Review r = new Review();
                r.setOrder(buildRef(orderId));
                r.setUser(sessionUser);
                r.setProduct(buildProductRef(productId));
                r.setRating(rating);
                r.setComment(comment);
                reviewDAO.save(r);
            }
        }

        resp.sendRedirect(req.getContextPath() + "/orders/" + orderId);
    }

    // ── Helpers ──────────────────────────────────────────────────────

    private Order buildRef(Long orderId) {
        Order o = new Order();
        o.setId(orderId);
        return o;
    }

    private Product buildProductRef(Long productId) {
        Product p = new Product();
        p.setId(productId);
        return p;
    }

    private Long parseLong(String s) {
        try { return (s != null && !s.isEmpty()) ? Long.parseLong(s.trim()) : null; }
        catch (NumberFormatException e) { return null; }
    }

    private Integer parseInteger(String s) {
        try { return (s != null && !s.isEmpty()) ? Integer.parseInt(s.trim()) : null; }
        catch (NumberFormatException e) { return null; }
    }
}
