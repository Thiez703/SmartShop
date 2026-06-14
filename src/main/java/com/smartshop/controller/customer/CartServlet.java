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

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        // AJAX endpoint: GET /cart?action=count → trả JSON số lượng item
        String action = req.getParameter("action");
        if ("count".equals(action)) {
            resp.setContentType("application/json;charset=UTF-8");
            int count = (sessionUser != null) ? cartDAO.countItems(sessionUser.getId()) : 0;
            resp.getWriter().write("{\"count\":" + count + "}");
            return;
        }

        if ("preview".equals(action)) {
            resp.setContentType("application/json;charset=UTF-8");
            if (sessionUser == null) {
                resp.getWriter().write("{\"items\":[],\"total\":0}");
                return;
            }
            List<CartItem> items = cartDAO.findCartItemsByUserId(sessionUser.getId());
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
                    .append(",\"productName\":\"")
                    .append(ci.getProduct().getName().replace("\"", "\\\""))
                    .append("\",\"imageUrl\":\"").append(img)
                    .append("\",\"price\":").append(ci.getProduct().getPrice())
                    .append(",\"quantity\":").append(ci.getQuantity())
                    .append("}");
            }
            json.append("],\"total\":").append(total).append("}");
            resp.getWriter().write(json.toString());
            return;
        }

        List<CartItem> cartItems = cartDAO.findCartItemsByUserId(sessionUser.getId());

        long cartTotal = cartItems.stream()
                .mapToLong(ci -> ci.getProduct().getPrice() * ci.getQuantity())
                .sum();

        req.setAttribute("cartItems", cartItems);
        req.setAttribute("cartTotal", cartTotal);

        req.getRequestDispatcher("/WEB-INF/views/customer/cart/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        String action = req.getParameter("action");
        if (action == null) action = "";

        switch (action) {
            case "add":
                handleAdd(req, resp, sessionUser);
                break;
            case "update":
                handleUpdate(req, resp, sessionUser);
                break;
            case "remove":
                handleRemove(req, resp, sessionUser);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/cart");
        }
    }

    // Thêm vào giỏ → redirect về trang trước hoặc /cart
    private void handleAdd(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {

        Long productId = parseLong(req.getParameter("productId"));
        int quantity   = parseIntOrDefault(req.getParameter("quantity"), 1);

        if (productId != null && quantity > 0) {
            Product product = productDAO.findById(productId);
            if (product != null && product.getStockQuantity() < quantity) {
                String msg = "Sản phẩm \"" + product.getName()
                    + "\" chỉ còn " + product.getStockQuantity() + " sản phẩm trong kho!";
                if ("XMLHttpRequest".equals(req.getHeader("X-Requested-With"))) {
                    resp.setStatus(HttpServletResponse.SC_CONFLICT);
                    resp.setContentType("application/json;charset=UTF-8");
                    resp.getWriter().write("{\"error\":\"" + escapeJson(msg) + "\"}");
                } else {
                    req.getSession().setAttribute("flashError", msg);
                    String referer = req.getHeader("Referer");
                    resp.sendRedirect(referer != null ? referer : req.getContextPath() + "/cart");
                }
                return;
            } else if (product != null) {
                cartDAO.addItem(user.getId(), productId, quantity);
            }
        }

        // Nếu có param "redirect" hợp lệ (phải bắt đầu bằng /) → dùng nó (vd: /checkout)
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

    // Cập nhật số lượng → trả về 200 OK (AJAX)
    private void handleUpdate(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {

        Long cartItemId = parseLong(req.getParameter("cartItemId"));
        int quantity    = parseIntOrDefault(req.getParameter("quantity"), 1);

        if (cartItemId != null && quantity > 0) {
            cartDAO.updateQuantity(cartItemId, user.getId(), quantity);
        }
        resp.setStatus(HttpServletResponse.SC_OK);
    }

    // Xóa item → trả về 200 OK (AJAX)
    private void handleRemove(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {

        Long cartItemId = parseLong(req.getParameter("cartItemId"));
        if (cartItemId != null) {
            cartDAO.removeItem(cartItemId, user.getId());
        }
        resp.setStatus(HttpServletResponse.SC_OK);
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
