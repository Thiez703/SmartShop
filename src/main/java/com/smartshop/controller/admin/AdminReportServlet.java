package com.smartshop.controller.admin;

import com.smartshop.dao.OrderDAO;
import com.smartshop.dao.ProductDAO;
import com.smartshop.dao.UserDAO;
import com.smartshop.entity.OrderStatus;
import com.smartshop.entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/reports")
public class AdminReportServlet extends HttpServlet {

    private OrderDAO   orderDAO   = new OrderDAO();
    private ProductDAO productDAO = new ProductDAO();
    private UserDAO    userDAO    = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String tab = req.getParameter("tab");
        if (tab == null || tab.isEmpty()) tab = "revenue";
        req.setAttribute("tab", tab);

        // ── Năm lọc ──────────────────────────────────────
        int year = LocalDate.now().getYear();
        try { year = Integer.parseInt(req.getParameter("year")); } catch (Exception ignored) {}
        req.setAttribute("year", year);

        // ── Tổng doanh thu / doanh thu tháng này ─────────
        long totalRevenue   = orderDAO.getTotalRevenue();
        long monthlyRevenue = orderDAO.getMonthlyRevenue();
        req.setAttribute("totalRevenue",   totalRevenue);
        req.setAttribute("monthlyRevenue", monthlyRevenue);

        // ── Số đơn theo trạng thái ────────────────────────
        long cancelledCount      = orderDAO.countAll(OrderStatus.CANCELLED);
        long totalOrderCount     = orderDAO.countAll((OrderStatus) null);
        long nonCancelledCount   = totalOrderCount - cancelledCount;
        req.setAttribute("cancelledCount",    cancelledCount);
        req.setAttribute("totalOrderCount",   totalOrderCount);
        req.setAttribute("nonCancelledCount", nonCancelledCount);

        // ── Thống kê khách hàng ───────────────────────────
        long totalCustomers      = userDAO.countCustomers();
        long newCustomersMonth   = userDAO.countNewCustomersThisMonth();
        long customersWithOrders = userDAO.countCustomersWithOrders();
        req.setAttribute("totalCustomers",      totalCustomers);
        req.setAttribute("newCustomersMonth",   newCustomersMonth);
        req.setAttribute("customersWithOrders", customersWithOrders);

        // ── Doanh thu theo tháng (năm đã chọn) ───────────
        List<Object[]> rawRevenue = orderDAO.getRevenueDataByMonth(year);
        Map<Integer, long[]> revenueByMonth = new LinkedHashMap<>();
        for (int m = 1; m <= 12; m++) {
            revenueByMonth.put(m, new long[]{0L, 0L}); // [orderCount, revenue]
        }
        for (Object[] row : rawRevenue) {
            int  month   = ((Number) row[0]).intValue();
            long count   = ((Number) row[1]).longValue();
            long revenue = row[2] != null ? ((Number) row[2]).longValue() : 0L;
            revenueByMonth.put(month, new long[]{count, revenue});
        }
        req.setAttribute("revenueByMonth", revenueByMonth);

        // ── Top SP bán chạy (có filter ngày) ─────────────
        String fromParam = req.getParameter("fromDate");
        String toParam   = req.getParameter("toDate");
        LocalDateTime fromDate = null, toDate = null;
        if (fromParam != null && !fromParam.isEmpty()) {
            try { fromDate = LocalDate.parse(fromParam).atStartOfDay(); } catch (Exception ignored) {}
        }
        if (toParam != null && !toParam.isEmpty()) {
            try { toDate = LocalDate.parse(toParam).atTime(23, 59, 59); } catch (Exception ignored) {}
        }
        req.setAttribute("fromDate", fromParam != null ? fromParam : "");
        req.setAttribute("toDate",   toParam   != null ? toParam   : "");

        List<Product>    topProducts = productDAO.findTopSelling(10, fromDate, toDate);
        Map<Long, Long>  soldCounts  = productDAO.findTopSoldCounts(10, fromDate, toDate);
        req.setAttribute("topProducts", topProducts);
        req.setAttribute("soldCounts",  soldCounts);

        req.getRequestDispatcher("/WEB-INF/views/admin/report/report.jsp").forward(req, resp);
    }
}
