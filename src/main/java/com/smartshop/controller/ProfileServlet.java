package com.smartshop.controller;

import com.smartshop.dao.AddressDAO;
import com.smartshop.dao.UserDAO;
import com.smartshop.entity.Address;
import com.smartshop.entity.User;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final AddressDAO addressDAO = new AddressDAO();

    // ── GET ────────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        List<Address> addresses = addressDAO.findByUserId(sessionUser.getId());
        req.setAttribute("addresses", addresses);

        // Flash message từ redirect sau POST
        HttpSession session = req.getSession(false);
        String flash = (String) session.getAttribute("flashMsg");
        if (flash != null) {
            req.setAttribute("successMsg", flash);
            session.removeAttribute("flashMsg");
        }
        String flashErr = (String) session.getAttribute("flashErr");
        if (flashErr != null) {
            req.setAttribute("errorMsg", flashErr);
            session.removeAttribute("flashErr");
        }

        req.getRequestDispatcher("/WEB-INF/views/account/profile.jsp").forward(req, resp);
    }

    // ── POST ────────────────────────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "";

        switch (action) {
            case "updateInfo":
                handleUpdateInfo(req, resp);
                break;
            case "changePassword":
                handleChangePassword(req, resp);
                break;
            case "addAddress":
                handleAddAddress(req, resp);
                break;
            case "deleteAddress":
                handleDeleteAddress(req, resp);
                break;
            case "setDefault":
                handleSetDefault(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/profile");
        }
    }

    // ── Cập nhật thông tin cá nhân ───────────────────────────────────
    private void handleUpdateInfo(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        String fullname = req.getParameter("fullname");
        String email = req.getParameter("email");

        if ((fullname == null || fullname.trim().isEmpty()) || (email == null || email.trim().isEmpty())) {
            req.getSession(false).setAttribute("flashErr", "Họ tên và email không được để trống.");
            resp.sendRedirect(req.getContextPath() + "/profile?tab=info");
            return;
        }

        User user = userDAO.findById(sessionUser.getId()).orElse(null);
        if (user == null) {
            req.getSession(false).setAttribute("flashErr", "Tài khoản không tồn tại, vui lòng đăng nhập lại.");
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        user.setFullname(fullname.trim());
        user.setEmail(email.trim());
        userDAO.update(user);

        // Cập nhật session
        sessionUser.setFullname(user.getFullname());
        sessionUser.setEmail(user.getEmail());

        req.getSession(false).setAttribute("flashMsg", "Cập nhật thông tin thành công!");
        resp.sendRedirect(req.getContextPath() + "/profile?tab=info");
    }

    // ── Đổi mật khẩu ────────────────────────────────────────────────
    private void handleChangePassword(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        String curPwd = req.getParameter("curPwd");
        String newPwd = req.getParameter("newPwd");
        String confirmPwd = req.getParameter("confirmPwd");

        User user = userDAO.findById(sessionUser.getId()).orElse(null);
        if (user == null || !BCrypt.checkpw(curPwd, user.getPassword())) {
            req.getSession(false).setAttribute("flashErr", "Mật khẩu hiện tại không đúng.");
            resp.sendRedirect(req.getContextPath() + "/profile?tab=password");
            return;
        }
        if ((newPwd == null || newPwd.trim().isEmpty()) || newPwd.length() < 6) {
            req.getSession(false).setAttribute("flashErr", "Mật khẩu mới phải có ít nhất 6 ký tự.");
            resp.sendRedirect(req.getContextPath() + "/profile?tab=password");
            return;
        }
        if (!newPwd.equals(confirmPwd)) {
            req.getSession(false).setAttribute("flashErr", "Xác nhận mật khẩu không khớp.");
            resp.sendRedirect(req.getContextPath() + "/profile?tab=password");
            return;
        }

        user.setPassword(BCrypt.hashpw(newPwd, BCrypt.gensalt()));
        userDAO.update(user);

        req.getSession(false).setAttribute("flashMsg", "Đổi mật khẩu thành công!");
        resp.sendRedirect(req.getContextPath() + "/profile?tab=password");
    }

    // ── Thêm địa chỉ ────────────────────────────────────────────────
    private void handleAddAddress(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        String fullname = req.getParameter("addrFullname");
        String phone = req.getParameter("addrPhone");
        String province = req.getParameter("addrProvince");
        String district = req.getParameter("addrDistrict");
        String detail = req.getParameter("addrDetail");

        if ((fullname == null || fullname.trim().isEmpty()) || (phone == null || phone.trim().isEmpty()) || (province == null || province.trim().isEmpty())
                || (district == null || district.trim().isEmpty()) || (detail == null || detail.trim().isEmpty())) {
            req.getSession(false).setAttribute("flashErr", "Vui lòng điền đầy đủ thông tin địa chỉ.");
            resp.sendRedirect(req.getContextPath() + "/profile?tab=address");
            return;
        }

        // Nếu chưa có địa chỉ nào, tự đặt làm mặc định
        boolean isFirst = addressDAO.findByUserId(sessionUser.getId()).isEmpty();

        Address addr = new Address();
        addr.setUser(sessionUser);
        addr.setFullname(fullname.trim());
        addr.setPhone(phone.trim());
        addr.setProvince(province.trim());
        addr.setDistrict(district.trim());
        addr.setDetail(detail.trim());
        addr.setDefault(isFirst);
        addressDAO.save(addr);

        req.getSession(false).setAttribute("flashMsg", "Thêm địa chỉ thành công!");
        resp.sendRedirect(req.getContextPath() + "/profile?tab=address");
    }

    // ── Xóa địa chỉ ─────────────────────────────────────────────────
    private void handleDeleteAddress(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        Long addressId = parseLong(req.getParameter("addressId"));
        if (addressId != null) {
            addressDAO.deleteById(addressId, sessionUser.getId());
        }
        req.getSession(false).setAttribute("flashMsg", "Đã xóa địa chỉ.");
        resp.sendRedirect(req.getContextPath() + "/profile?tab=address");
    }

    // ── Đặt địa chỉ mặc định ────────────────────────────────────────
    private void handleSetDefault(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        Long addressId = parseLong(req.getParameter("addressId"));
        if (addressId != null) {
            addressDAO.setDefault(addressId, sessionUser.getId());
        }
        req.getSession(false).setAttribute("flashMsg", "Đã cập nhật địa chỉ mặc định.");
        resp.sendRedirect(req.getContextPath() + "/profile?tab=address");
    }

    // ── Helpers ──────────────────────────────────────────────────────

    private Long parseLong(String s) {
        try {
            return (s != null && !s.isEmpty()) ? Long.parseLong(s) : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
