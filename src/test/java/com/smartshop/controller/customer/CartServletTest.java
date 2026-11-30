package com.smartshop.controller.customer;

import com.smartshop.DbTestBase;
import com.smartshop.dao.CartDAO;
import com.smartshop.entity.CartItem;
import com.smartshop.entity.Product;
import com.smartshop.entity.User;
import org.junit.Before;
import org.junit.Test;

import javax.servlet.http.HttpServletResponse;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/** Test CartServlet.doPost (add / update / remove) với CartDAO + ProductDAO + MySQL thật, request kiểu AJAX. */
public class CartServletTest extends DbTestBase {

    private User user;
    private Product product;
    private final CartDAO cartDao = new CartDAO();

    @Before
    public void seed() {
        user = newUser("an@smartshop.com", true);
        product = newProduct("Tai nghe", 120000, 5);
        when(session.getAttribute("sessionUser")).thenReturn(user);
        when(req.getHeader("X-Requested-With")).thenReturn("XMLHttpRequest");
    }

    private void post(String action, String productId, String cartItemId, String quantity) throws Exception {
        params.put("action", action);
        params.put("productId", productId);
        params.put("cartItemId", cartItemId);
        params.put("quantity", quantity);
        new CartServlet().doPost(req, resp);
    }

    private void add(int quantity) throws Exception {
        post("add", String.valueOf(product.getId()), null, String.valueOf(quantity));
    }

    private CartItem onlyItem() {
        return cartDao.findCartItemsByUserId(user.getId()).get(0);
    }

    /** Phân vùng tương đương (hợp lệ): thêm mới, rồi thêm lại cùng sản phẩm phải gộp vào 1 dòng. */
    @Test
    public void tc01_addValidProduct_thenSameProductAgain_mergesIntoOneRow() throws Exception {
        add(2);
        assertEquals(1, cartDao.countItems(user.getId()));
        assertEquals(2, onlyItem().getQuantity());

        add(1);
        assertEquals(1, cartDao.countItems(user.getId()));
        assertEquals(3, onlyItem().getQuantity());
        verify(resp, times(2)).setStatus(HttpServletResponse.SC_OK);
    }

    /** Giá trị biên (tồn kho 5): 0 và -1 bỏ qua, 6 bị từ chối 409, đúng 5 được chấp nhận. */
    @Test
    public void tc02_addQuantityBoundaries_aroundStock() throws Exception {
        add(0);
        add(-1);
        assertEquals(0, cartDao.countItems(user.getId()));

        add(6);
        assertEquals(0, cartDao.countItems(user.getId()));
        verify(resp).setStatus(HttpServletResponse.SC_CONFLICT);
        assertTrue(body.toString().contains("chỉ còn 5 sản phẩm trong kho"));

        add(5);
        assertEquals(5, onlyItem().getQuantity());
    }

    /** Đoán lỗi. BUG: handleAdd chỉ so quantity mới với kho, không cộng số đã có trong giỏ -> giỏ vượt tồn kho. */
    @Test
    public void tc03_addTwice_totalOverStock_isRejected() throws Exception {
        add(3);
        add(3);

        assertEquals("Tổng trong giỏ không được vượt tồn kho 5", 3, onlyItem().getQuantity());
    }

    /** Giá trị biên khi cập nhật. BUG: handleUpdate không kiểm tra tồn kho -> 6 > kho 5 vẫn được lưu. */
    @Test
    public void tc04_updateQuantity_boundaryAroundStock() throws Exception {
        cartDao.addItem(user.getId(), product.getId(), 1);
        String itemId = String.valueOf(onlyItem().getId());

        post("update", null, itemId, "5");
        assertEquals(5, onlyItem().getQuantity());

        post("update", null, itemId, "6");
        assertEquals("Số lượng trong giỏ không được vượt tồn kho 5", 5, onlyItem().getQuantity());
    }

    /** Phân vùng tương đương + phân quyền: id sai định dạng, id của người khác, id của chính mình. */
    @Test
    public void tc05_removeItem_invalidId_otherUsersItem_ownItem() throws Exception {
        User other = newUser("khac@smartshop.com", true);
        cartDao.addItem(user.getId(), product.getId(), 1);
        cartDao.addItem(other.getId(), product.getId(), 1);
        long ownId = onlyItem().getId();
        long otherId = cartDao.findCartItemsByUserId(other.getId()).get(0).getId();

        post("remove", null, "abc", null);
        assertEquals(1, cartDao.countItems(user.getId()));

        post("remove", null, String.valueOf(otherId), null);
        assertEquals("Không được xóa giỏ hàng của người khác", 1, cartDao.countItems(other.getId()));

        post("remove", null, String.valueOf(ownId), null);
        assertEquals(0, cartDao.countItems(user.getId()));
        assertEquals(1, cartDao.countItems(other.getId()));
    }
}
