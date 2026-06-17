package com.smartshop.controller.customer;

import com.smartshop.dao.CartDAO;
import com.smartshop.dao.ProductDAO;
import com.smartshop.entity.CartItem;
import com.smartshop.entity.Product;
import com.smartshop.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private final CartDAO    cartDAO    = new CartDAO();
    private final ProductDAO productDAO = new ProductDAO();

    // ========================================================================
    // MAIN ENTRY POINTS (LIFECYCLE)
    // ========================================================================

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        String action = req.getParameter("action");
        if (action == null) action = "";

        switch (action) {
            case "count":
                // Lấy số lượng sản phẩm trong giỏ hàng
                handleGetCount(resp, sessionUser);
                break;
            case "preview":
                // Lấy thông tin xem trước nhanh giỏ hàng
                handleGetPreview(resp, sessionUser);
                break;
            default:
                // Hiển thị trang giỏ hàng chi tiết
                renderCartPage(req, resp, sessionUser);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        String action = req.getParameter("action");
        if (action == null) action = "";

        switch (action) {
            case "add": // Thêm sản phẩm vào giỏ hàng
                handleAdd(req, resp, sessionUser);
                break;
            case "update": // Cập nhật số lượng sản phẩm trong giỏ
                handleUpdate(req, resp, sessionUser);
                break;
            case "remove": // Xóa sản phẩm khỏi giỏ hàng
                handleRemove(req, resp, sessionUser);
                break;
            default: // Chuyển hướng về trang giỏ hàng nếu action không hợp lệ
                resp.sendRedirect(req.getContextPath() + "/cart");
        }
    }

    // ========================================================================
    // READ HANDLERS (GET ACTIONS)
    // ========================================================================

    /**
     * AJAX endpoint: Trả về số lượng item trong giỏ hàng.
     */
    private void handleGetCount(HttpServletResponse resp, User user) throws IOException {
        resp.setContentType("application/json;charset=UTF-8");
        int count = (user != null) ? cartDAO.countItems(user.getId()) : 0;
        resp.getWriter().write("{\"count\":" + count + "}");
    }

    /**
     * AJAX endpoint: Trả về JSON chứa danh sách item thu gọn để xem nhanh (Preview).
     */
    private void handleGetPreview(HttpServletResponse resp, User user) throws IOException {
        resp.setContentType("application/json;charset=UTF-8");
        
        if (user == null) {
            resp.getWriter().write("{\"items\":[],\"total\":0}");
            return;
        }

        List<CartItem> items = cartDAO.findCartItemsByUserId(user.getId());
        long total = items.stream()
                .mapToLong(ci -> ci.getProduct().getPrice() * ci.getQuantity())
                .sum();

        StringBuilder json = new StringBuilder("{\"items\":[");
        for (int i = 0; i < items.size(); i++) {
            CartItem ci = items.get(i);
            if (i > 0) json.append(",");
            
            String img = ci.getProduct().getMainImageUrl();
            if (img == null) img = "/assets/images/no-image.svg";

            json.append("{\"id\":").append(ci.getId())
                .append(",\"productName\":\"").append(escapeJson(ci.getProduct().getName()))
                .append("\",\"imageUrl\":\"").append(img)
                .append("\",\"price\":").append(ci.getProduct().getPrice())
                .append(",\"quantity\":").append(ci.getQuantity())
                .append("}");
        }
        json.append("],\"total\":").append(total).append("}");
        resp.getWriter().write(json.toString());
    }

    /**
     * Chuyển hướng người dùng tới trang giỏ hàng chi tiết (cart.jsp).
     */
    private void renderCartPage(HttpServletRequest req, HttpServletResponse resp, User user)
            throws ServletException, IOException {
        
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        List<CartItem> cartItems = cartDAO.findCartItemsByUserId(user.getId());
        long cartTotal = cartItems.stream()
                .mapToLong(ci -> ci.getProduct().getPrice() * ci.getQuantity())
                .sum();

        req.setAttribute("cartItems", cartItems);
        req.setAttribute("cartTotal", cartTotal);
        req.getRequestDispatcher("/WEB-INF/views/customer/cart/cart.jsp").forward(req, resp);
    }

    // ========================================================================
    // WRITE HANDLERS (POST ACTIONS)
    // ========================================================================

    /**
     * Thêm sản phẩm vào giỏ hàng.
     */
    private void handleAdd(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {

        Long productId = parseLong(req.getParameter("productId"));
        int quantity   = parseIntOrDefault(req.getParameter("quantity"), 1);

        if (productId != null && quantity > 0) {
            Product product = productDAO.findById(productId);

            // Kiểm tra tồn kho
            if (product != null && product.getStockQuantity() < quantity) {
                sendAddError(req, resp, product);
                return;
            } else if (product != null) {
                cartDAO.addItem(user.getId(), productId, quantity);
            }
        }

        // AJAX (cartApi.js addItem) → trả 200 để JS gọi refreshBadge
        // Non-AJAX (buyNow form submit) → redirect theo param hoặc Referer
        if ("XMLHttpRequest".equals(req.getHeader("X-Requested-With"))) {
            resp.setStatus(HttpServletResponse.SC_OK);
        } else {
            handlePostRedirect(req, resp);
        }
    }

    /**
     * Cập nhật số lượng sản phẩm trong giỏ (Dùng AJAX).
     */
    private void handleUpdate(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {
        Long cartItemId = parseLong(req.getParameter("cartItemId"));
        int quantity    = parseIntOrDefault(req.getParameter("quantity"), 1);

        if (cartItemId != null && quantity > 0) {
            cartDAO.updateQuantity(cartItemId, user.getId(), quantity);
        }
        resp.setStatus(HttpServletResponse.SC_OK);
    }

    /**
     * Xóa sản phẩm khỏi giỏ hàng (Dùng AJAX).
     */
    private void handleRemove(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {
        Long cartItemId = parseLong(req.getParameter("cartItemId"));
        if (cartItemId != null) {
            cartDAO.removeItem(cartItemId, user.getId());
        }
        resp.setStatus(HttpServletResponse.SC_OK);
    }

    // ========================================================================
    // INTERNAL HELPERS
    // ========================================================================

    private void sendAddError(HttpServletRequest req, HttpServletResponse resp, Product product) throws IOException {
        String msg = "Sản phẩm \"" + product.getName() + "\" chỉ còn " + product.getStockQuantity() + " sản phẩm trong kho!";
        
        if ("XMLHttpRequest".equals(req.getHeader("X-Requested-With"))) {
            resp.setStatus(HttpServletResponse.SC_CONFLICT);
            resp.setContentType("application/json;charset=UTF-8");
            resp.getWriter().write("{\"error\":\"" + escapeJson(msg) + "\"}");
        } else {
            req.getSession().setAttribute("flashError", msg);
            String referer = req.getHeader("Referer");
            resp.sendRedirect(referer != null ? referer : req.getContextPath() + "/cart");
        }
    }

    private void handlePostRedirect(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String redirectParam = req.getParameter("redirect");
        if (redirectParam != null && !redirectParam.isEmpty() && redirectParam.startsWith("/")) {
            resp.sendRedirect(req.getContextPath() + redirectParam);
            return;
        }
        String referer = req.getHeader("Referer");
        resp.sendRedirect(referer != null ? referer : req.getContextPath() + "/cart");
    }

    private String escapeJson(String s) {
        return s == null ? "" : s.replace("\\", "\\\\").replace("\"", "\\\"");
    }

    private Long parseLong(String s) {
        try { return (s != null && !s.isEmpty()) ? Long.parseLong(s.trim()) : null; }
        catch (NumberFormatException e) { return null; }
    }

    private int parseIntOrDefault(String s, int def) {
        try { return (s != null && !s.isEmpty()) ? Integer.parseInt(s.trim()) : def; }
        catch (NumberFormatException e) { return def; }
    }
}
