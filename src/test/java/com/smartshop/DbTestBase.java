package com.smartshop;

import com.smartshop.dao.AddressDAO;
import com.smartshop.dao.ProductDAO;
import com.smartshop.dao.UserDAO;
import com.smartshop.entity.Address;
import com.smartshop.entity.Product;
import com.smartshop.entity.User;
import com.smartshop.util.JPAUtil;
import org.junit.Before;
import org.mindrot.jbcrypt.BCrypt;

import javax.persistence.EntityManager;
import javax.servlet.RequestDispatcher;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.HashMap;
import java.util.Map;

import static org.junit.Assert.assertEquals;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

/**
 * Nền cho test servlet: chạy DAO + Hibernate + MySQL thật (DB smartshop_test).
 * Chỉ HttpServletRequest/Response/Session được mock vì unit test không có Tomcat.
 */
public abstract class DbTestBase {

    public static final String PASSWORD = "Test@1234";
    private static final String[] TABLES = {"notifications", "review_images", "reviews", "order_details",
            "orders", "cart_items", "product_images", "products", "addresses", "categories", "users"};

    protected HttpServletRequest req;
    protected HttpServletResponse resp;
    protected HttpSession session;
    protected RequestDispatcher dispatcher;
    protected StringWriter body;
    protected final Map<String, String> params = new HashMap<>();

    @Before
    public void resetDbAndRequest() throws Exception {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            // Chốt chặn: không bao giờ xóa dữ liệu nếu lỡ trỏ nhầm sang DB thật.
            Object db = em.createNativeQuery("SELECT DATABASE()").getSingleResult();
            assertEquals("Test phải chạy trên DB smartshop_test", "smartshop_test", db);
            em.getTransaction().begin();
            for (String t : TABLES) em.createNativeQuery("DELETE FROM " + t).executeUpdate();
            em.getTransaction().commit();
        } finally {
            em.close();
        }

        params.clear();
        body = new StringWriter();
        req = mock(HttpServletRequest.class);
        resp = mock(HttpServletResponse.class);
        session = mock(HttpSession.class);
        dispatcher = mock(RequestDispatcher.class);
        when(req.getParameter(anyString())).thenAnswer(i -> params.get(i.<String>getArgument(0)));
        when(req.getRequestDispatcher(anyString())).thenReturn(dispatcher);
        when(req.getContextPath()).thenReturn("/SmartShop");
        when(req.getSession(true)).thenReturn(session);
        when(req.getSession(false)).thenReturn(session);
        when(resp.getWriter()).thenReturn(new PrintWriter(body));
    }

    protected User newUser(String email, boolean active) {
        return newUser(email, active, false);
    }

    protected User newUser(String email, boolean active, boolean admin) {
        User u = User.builder().email(email).fullname("Nguyen Van An")
                .password(BCrypt.hashpw(PASSWORD, BCrypt.gensalt(4)))
                .isAdmin(admin).active(active).build();
        new UserDAO().save(u);
        return u;
    }

    protected Product newProduct(String name, long price, int stock) {
        Product p = Product.builder().name(name).price(price).stockQuantity(stock).active(true).build();
        new ProductDAO().save(p);
        return p;
    }

    protected void setStock(Product p, int stock) {
        ProductDAO dao = new ProductDAO();
        Product managed = dao.findById(p.getId());
        managed.setStockQuantity(stock);
        dao.update(managed);
    }

    protected Address newAddress(User owner) {
        return new AddressDAO().save(Address.builder().user(owner).fullname("Nguyen Van An")
                .phone("0901234567").province("TP.HCM").district("Quan 1").detail("1 Le Loi").build());
    }

    /** Đếm bằng JPQL trên DB thật để assert trạng thái sau khi servlet chạy. */
    protected long count(String jpql) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(jpql, Long.class).getSingleResult();
        } finally {
            em.close();
        }
    }

    protected int stockOf(Product p) {
        return new ProductDAO().findById(p.getId()).getStockQuantity();
    }
}
