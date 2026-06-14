package com.smartshop.controller.customer;

import com.smartshop.dao.OrderDAO;
import com.smartshop.dao.ProductDAO;
import com.smartshop.dao.ReviewDAO;
import com.smartshop.entity.Order;
import com.smartshop.entity.OrderStatus;
import com.smartshop.entity.Product;
import com.smartshop.entity.Review;
import com.smartshop.entity.ReviewImage;
import com.smartshop.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@WebServlet("/review")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024, maxRequestSize = 25 * 1024 * 1024)
public class ReviewServlet extends HttpServlet {

    private final ReviewDAO  reviewDAO  = new ReviewDAO();
    private final OrderDAO   orderDAO   = new OrderDAO();
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Long orderId   = parseLong(req.getParameter("orderId"));
        Long productId = parseLong(req.getParameter("productId"));

        if (orderId == null || productId == null) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        // Nếu đã review rồi → redirect về chi tiết đơn hàng
        if (reviewDAO.hasReviewed(orderId, productId)) {
            resp.sendRedirect(req.getContextPath() + "/orders/detail?id=" + orderId);
            return;
        }

        // Load sản phẩm (kèm ảnh + category)
        Optional<Product> productOpt = productDAO.findByIdWithDetails(productId);
        if (!productOpt.isPresent()) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        req.setAttribute("product", productOpt.get());
        req.setAttribute("orderId", orderId);

        javax.servlet.http.HttpSession session = req.getSession(false);
        if (session != null) {
            String err = (String) session.getAttribute("reviewError");
            if (err != null) {
                req.setAttribute("errorMsg", err);
                session.removeAttribute("reviewError");
            }
        }

        req.getRequestDispatcher("/WEB-INF/views/customer/review/review.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            handleDelete(req, resp, sessionUser);
            return;
        }

        // AJAX: trả plain text
        resp.setContentType("text/plain;charset=UTF-8");

        Long    orderId   = parseLong(req.getParameter("orderId"));
        Long    productId = parseLong(req.getParameter("productId"));
        Integer rating    = parseInteger(req.getParameter("rating"));
        String  comment   = req.getParameter("comment");

        if (orderId == null || productId == null) {
            resp.getWriter().write("ERROR: Thông tin đơn hàng không hợp lệ.");
            return;
        }

        Optional<OrderStatus> statusOpt = orderDAO.findStatusByIdAndUser(orderId, sessionUser.getId());
        if (!statusOpt.isPresent() || statusOpt.get() != OrderStatus.DELIVERED) {
            resp.getWriter().write("ERROR: Chỉ có thể đánh giá sản phẩm trong đơn hàng đã giao thành công.");
            return;
        }

        if (rating == null || rating < 1 || rating > 5) {
            resp.getWriter().write("ERROR: Vui lòng chọn số sao đánh giá.");
            return;
        }

        if (comment == null || comment.trim().length() < 20) {
            resp.getWriter().write("ERROR: Nhận xét phải có ít nhất 20 ký tự.");
            return;
        }

        try {
            List<Part> imageParts = getValidImageParts(req);

            Optional<Review> existing = reviewDAO.findByOrderAndProduct(orderId, productId);
            Review savedReview;

            if (existing.isPresent()) {
                Review r = existing.get();
                r.setRating(rating);
                r.setComment(comment.trim());
                reviewDAO.update(r);
                savedReview = r;
            } else {
                if (reviewDAO.hasReviewed(orderId, productId)) {
                    resp.getWriter().write("ERROR: Bạn đã đánh giá sản phẩm này rồi.");
                    return;
                }
                Review r = new Review();
                r.setOrder(buildOrderRef(orderId));
                r.setUser(sessionUser);
                r.setProduct(buildProductRef(productId));
                r.setRating(rating);
                r.setComment(comment.trim());
                savedReview = reviewDAO.save(r);
            }

            if (!imageParts.isEmpty()) {
                String uploadDir = getServletContext().getRealPath("/uploads/reviews/");
                new File(uploadDir).mkdirs();
                for (Part part : imageParts) {
                    String fileName = saveFile(part, uploadDir);
                    ReviewImage img = new ReviewImage();
                    img.setReview(savedReview);
                    img.setImageUrl("/uploads/reviews/" + fileName);
                    reviewDAO.saveImage(img);
                }
            }

            resp.getWriter().write("OK");
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("ERROR: Có lỗi xảy ra, vui lòng thử lại.");
        }
    }

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp, User sessionUser)
            throws IOException {
        Long reviewId  = parseLong(req.getParameter("reviewId"));
        Long productId = parseLong(req.getParameter("productId"));

        if (reviewId == null) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        reviewDAO.delete(reviewId, sessionUser.getId());

        String redirectUrl = productId != null
                ? req.getContextPath() + "/product?id=" + productId + "&deleted=1"
                : req.getContextPath() + "/orders";
        resp.sendRedirect(redirectUrl);
    }

    private List<Part> getValidImageParts(HttpServletRequest req) throws IOException, ServletException {
        return req.getParts().stream()
                .filter(p -> "images".equals(p.getName())
                        && p.getSubmittedFileName() != null
                        && !p.getSubmittedFileName().isEmpty()
                        && p.getSize() > 0)
                .limit(5)
                .collect(Collectors.toList());
    }

    private String saveFile(Part part, String uploadDir) throws IOException {
        String original = part.getSubmittedFileName();
        String ext = original.contains(".")
                ? original.substring(original.lastIndexOf('.'))
                : ".jpg";
        String fileName = UUID.randomUUID().toString() + ext;
        part.write(uploadDir + "/" + fileName);
        return fileName;
    }

    private void setFlashError(HttpServletRequest req, String msg) {
        req.getSession(false).setAttribute("reviewError", msg);
    }

    private Order buildOrderRef(Long orderId) {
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
