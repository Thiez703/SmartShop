package com.smartshop.controller.customer;

import com.smartshop.DbTestBase;
import com.smartshop.dao.CartDAO;
import com.smartshop.dao.OrderDAO;
import com.smartshop.dao.ProductDAO;
import com.smartshop.entity.Address;
import com.smartshop.entity.Order;
import com.smartshop.entity.OrderDetail;
import com.smartshop.entity.OrderStatus;
import com.smartshop.entity.Product;
import com.smartshop.entity.User;
import org.junit.Before;
import org.junit.Test;
import org.mockito.ArgumentCaptor;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.fail;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.startsWith;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/** Test CheckoutServlet.doPost với 4 DAO + NotificationUtil + MySQL thật. Email gửi async tới cổng chết nên không ra ngoài. */
public class CheckoutServletTest extends DbTestBase {

    private static final String MSG_NO_ADDRESS = "Vui lòng chọn hoặc nhập địa chỉ giao hàng.";
    private static final String ORDERS = "SELECT COUNT(o) FROM Order o";

    private User user;
    private Product headphone;
    private Product mouse;
    private final CartDAO cartDao = new CartDAO();

    @Before
    public void seed() {
        user = newUser("an@smartshop.com", true);
        headphone = newProduct("Tai nghe", 120000, 10);
        mouse = newProduct("Chuột", 50000, 10);
        when(session.getAttribute("sessionUser")).thenReturn(user);
    }

    private long cartItemId(Product p) {
        return cartDao.findCartItemsByUserId(user.getId()).stream()
                .filter(ci -> ci.getProduct().getId().equals(p.getId())).findFirst().get().getId();
    }

    private void checkout() throws Exception {
        new CheckoutServlet().doPost(req, resp);
    }

    /**
     * Phân vùng tương đương cho giỏ/selectedItems: giỏ trống, id không thuộc giỏ, id sai định dạng.
     * BUG: filterSelected dùng Long.parseLong không bắt NumberFormatException -> HTTP 500.
     */
    @Test
    public void tc01_cartSelection_empty_unknownId_malformedId() throws Exception {
        checkout();
        verify(resp, times(1)).sendRedirect("/SmartShop/cart");

        cartDao.addItem(user.getId(), headphone.getId(), 2);
        when(req.getParameterValues("selectedItems")).thenReturn(new String[]{"999999"});
        checkout();
        verify(resp, times(2)).sendRedirect("/SmartShop/cart");
        assertEquals(0, count(ORDERS));

        when(req.getParameterValues("selectedItems")).thenReturn(new String[]{"abc"});
        try {
            checkout();
        } catch (NumberFormatException e) {
            fail("selectedItems sai định dạng làm servlet văng " + e);
        }
    }

    /** Phân vùng tương đương + phân quyền: không chọn / sai định dạng / không tồn tại / địa chỉ của người khác. */
    @Test
    public void tc02_invalidAddress_isRejected() throws Exception {
        Address foreign = newAddress(newUser("khac@smartshop.com", true));
        cartDao.addItem(user.getId(), headphone.getId(), 2);

        for (String addressId : new String[]{null, "xyz", "999999", String.valueOf(foreign.getId())}) {
            if (addressId == null) params.remove("addressId"); else params.put("addressId", addressId);
            checkout();
        }

        verify(req, times(4)).setAttribute("errorMsg", MSG_NO_ADDRESS);
        verify(resp, never()).sendRedirect(anyString());
        assertEquals(0, count(ORDERS));
        assertEquals(10, stockOf(headphone));
        assertEquals(1, cartDao.countItems(user.getId()));
    }

    /** Đoán lỗi. BUG: OrderDAO.save không kiểm tra Product.active -> vẫn bán được sản phẩm đã ngừng bán. */
    @Test
    public void tc03_inactiveProduct_cannotBeOrdered() throws Exception {
        Address addr = newAddress(user);
        cartDao.addItem(user.getId(), headphone.getId(), 2);
        new ProductDAO().deactivate(headphone.getId());
        params.put("addressId", String.valueOf(addr.getId()));

        checkout();

        assertEquals("Sản phẩm ngừng bán vẫn tạo được đơn", 0, count(ORDERS));
        assertEquals(10, stockOf(headphone));
    }

    /** Luồng hợp lệ: chỉ tính món được chọn, giá snapshot, trừ kho, xóa món đã mua khỏi giỏ, tạo thông báo. */
    @Test
    public void tc04_validOrder_onlySelectedItems_updatesStockCartAndNotification() throws Exception {
        Address addr = newAddress(user);
        cartDao.addItem(user.getId(), headphone.getId(), 2);
        cartDao.addItem(user.getId(), mouse.getId(), 1);
        params.put("addressId", String.valueOf(addr.getId()));
        when(req.getParameterValues("selectedItems"))
                .thenReturn(new String[]{String.valueOf(cartItemId(headphone))});

        checkout();

        ArgumentCaptor<String> redirect = ArgumentCaptor.forClass(String.class);
        verify(resp).sendRedirect(redirect.capture());
        assertEquals(1, count(ORDERS));
        Order saved = new OrderDAO().findAll(null, 1, 10).get(0);
        assertEquals("/SmartShop/order-success?id=" + saved.getId(), redirect.getValue());
        assertEquals(OrderStatus.PENDING, saved.getStatus());
        assertEquals(240000L, saved.getTotalPrice());

        Order full = new OrderDAO().findByIdForUser(saved.getId(), user.getId()).get();
        assertEquals(1, full.getOrderDetails().size());
        OrderDetail d = full.getOrderDetails().get(0);
        assertEquals("Tai nghe", d.getProductName());
        assertEquals(120000L, d.getPrice());
        assertEquals(2, d.getQuantity());

        assertEquals(8, stockOf(headphone));
        assertEquals(10, stockOf(mouse));
        assertEquals(1, cartDao.countItems(user.getId()));
        assertEquals(1, count("SELECT COUNT(n) FROM Notification n WHERE n.type = 'ORDER_PLACED'"));
    }

    /** Giá trị biên tồn kho: mua 2 khi kho 1 thì rollback sạch; nạp kho đúng 2 thì mua được và kho về 0. */
    @Test
    public void tc05_stockBoundary_failRollsBack_thenExactStockSucceeds() throws Exception {
        Address addr = newAddress(user);
        cartDao.addItem(user.getId(), headphone.getId(), 2);
        params.put("addressId", String.valueOf(addr.getId()));
        setStock(headphone, 1);

        checkout();

        verify(req).setAttribute("errorMsg", "Sản phẩm \"Tai nghe\" chỉ còn 1 sản phẩm trong kho!");
        verify(resp, never()).sendRedirect(anyString());
        assertEquals(0, count(ORDERS));
        assertEquals(1, stockOf(headphone));
        assertEquals(1, cartDao.countItems(user.getId()));
        assertEquals(0, count("SELECT COUNT(n) FROM Notification n"));

        setStock(headphone, 2);
        checkout();

        verify(resp).sendRedirect(startsWith("/SmartShop/order-success?id="));
        assertEquals(1, count(ORDERS));
        assertEquals(0, stockOf(headphone));
        assertEquals(0, cartDao.countItems(user.getId()));
    }
}
