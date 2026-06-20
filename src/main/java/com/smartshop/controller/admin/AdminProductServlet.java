package com.smartshop.controller.admin;

import com.smartshop.dao.CategoryDAO;
import com.smartshop.dao.ProductDAO;
import com.smartshop.entity.Category;
import com.smartshop.entity.Product;
import com.smartshop.entity.ProductImage;
import com.smartshop.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/admin/products")
@MultipartConfig(
        maxFileSize = 10 * 1024 * 1024,   // 10 MB mỗi file
        maxRequestSize = 50 * 1024 * 1024    // 50 MB toàn request (5 ảnh x 10MB)
)
public class AdminProductServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        if ("add".equals(action)) {
            req.setAttribute("categories", categoryDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/admin/product/add-product.jsp").forward(req, resp);
            return;
        } else if ("edit".equals(action)) {
            try {
                long id = Long.parseLong(req.getParameter("id"));
                Product product = productDAO.findByIdForAdmin(id);
                if (product == null) {
                    resp.sendRedirect(req.getContextPath() + "/admin/products?error=not_found");
                    return;
                }
                req.setAttribute("productEdit", product);
                req.setAttribute("categories", categoryDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/admin/product/edit-product.jsp").forward(req, resp);
                return;
            } catch (Exception e) {
                resp.sendRedirect(req.getContextPath() + "/admin/products?error=server_error");
                return;
            }
        }

        int page = 1;
        try {
            page = Integer.parseInt(req.getParameter("page"));
        } catch (Exception ignored) {
        }
        String keyword = req.getParameter("keyword");
        String catParam = req.getParameter("categoryId");
        String statusParam = req.getParameter("status");
        Long categoryId = null;
        try {
            categoryId = Long.parseLong(catParam);
        } catch (Exception ignored) {
        }

        // null = all, true = active only, false = inactive only
        Boolean activeFilter = null;
        if ("active".equals(statusParam)) activeFilter = Boolean.TRUE;
        if ("inactive".equals(statusParam)) activeFilter = Boolean.FALSE;

        int pageSize = 10;
        List<Long> catIds = categoryId != null ? Collections.singletonList(categoryId) : null;
        List<Product> products = productDAO.findFiltered(catIds, null, null, null,
                null, keyword, page, pageSize, activeFilter);
        long total = productDAO.countFiltered(catIds, null, null, null, keyword, activeFilter);
        int totalPages = (int) Math.ceil((double) total / pageSize);
        List<Category> categories = categoryDAO.findAll();

        req.setAttribute("products", products);
        req.setAttribute("categories", categories);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("currentPage", page);
        req.setAttribute("keyword", keyword);
        req.setAttribute("categoryId", categoryId);
        req.setAttribute("status", statusParam);
        req.getRequestDispatcher("/WEB-INF/views/admin/product/product-management.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        String uploadDir = getServletContext().getRealPath("/uploads/products/");
        new File(uploadDir).mkdirs();

        try {
            switch (action) {
                case "add":
                    handleAdd(req, resp, uploadDir);
                    break;
                case "edit":
                    handleEdit(req, resp, uploadDir);
                    break;
                case "delete":
                    handleDelete(req, resp, uploadDir);
                    break;
                default:
                    resp.sendRedirect(req.getContextPath() + "/admin/products");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/products?error=server_error");
        }
    }

    // ── ADD ──────────────────────────────────────────────────────────

    private void handleAdd(HttpServletRequest req, HttpServletResponse resp, String uploadDir)
            throws Exception {
        String name = req.getParameter("name").trim();
        long price = Long.parseLong(req.getParameter("price"));
        int stock = Integer.parseInt(req.getParameter("stockQuantity"));
        String description = req.getParameter("description");
        long categoryId = Long.parseLong(req.getParameter("categoryId"));
        boolean active = "on".equals(req.getParameter("active"))
                || "true".equals(req.getParameter("active"));

        if (name.isEmpty() || price <= 0 || stock < 0) {
            resp.sendRedirect(req.getContextPath() + "/admin/products?error=invalid_input");
            return;
        }

        EntityManager em = JPAUtil.getEntityManager();
        Category cat = em.find(Category.class, categoryId);
        em.close();

        Product product = new Product();
        product.setName(name);
        product.setPrice(price);
        product.setStockQuantity(stock);
        product.setDescription(description);
        product.setActive(active);
        product.setCategory(cat);
        productDAO.save(product);

        List<Part> imageParts = getValidImageParts(req);
        boolean isFirst = true;
        for (Part part : imageParts) {
            String fileName = saveFile(part, uploadDir);
            ProductImage img = new ProductImage();
            img.setProduct(product);
            img.setImageUrl("/uploads/products/" + fileName);
            img.setMain(isFirst);
            productDAO.saveImage(img);
            isFirst = false;
        }

        resp.sendRedirect(req.getContextPath() + "/admin/products?success=add");
    }

    // ── EDIT ─────────────────────────────────────────────────────────

    private void handleEdit(HttpServletRequest req, HttpServletResponse resp, String uploadDir)
            throws Exception {
        long id = Long.parseLong(req.getParameter("id"));
        String name = req.getParameter("name").trim();
        long price = Long.parseLong(req.getParameter("price"));
        int stock = Integer.parseInt(req.getParameter("stockQuantity"));
        String description = req.getParameter("description");
        long categoryId = Long.parseLong(req.getParameter("categoryId"));
        boolean active = "on".equals(req.getParameter("active"))
                || "true".equals(req.getParameter("active"));

        Product product = productDAO.findById(id);
        if (product == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/products?error=not_found");
            return;
        }

        EntityManager em = JPAUtil.getEntityManager();
        Category cat = em.find(Category.class, categoryId);
        em.close();

        product.setName(name);
        product.setPrice(price);
        product.setStockQuantity(stock);
        product.setDescription(description);
        product.setActive(active);
        product.setCategory(cat);
        productDAO.update(product);

        // Xóa ảnh được chọn xóa
        String[] deleteIds = req.getParameterValues("deleteImages[]");
        if (deleteIds != null) {
            for (String sid : deleteIds) {
                long imgId = Long.parseLong(sid);
                ProductImage img = productDAO.findImageById(imgId);
                if (img != null) {
                    new File(uploadDir + "/" +
                            img.getImageUrl().replace("/uploads/products/", "")).delete();
                    productDAO.deleteImage(imgId);
                }
            }
        }

        // Thêm ảnh mới
        List<Part> imageParts = getValidImageParts(req);
        List<ProductImage> remaining = productDAO.findImagesByProductId(id);
        boolean hasMain = remaining.stream().anyMatch(ProductImage::isMain);
        boolean isFirst = !hasMain;
        for (Part part : imageParts) {
            String fileName = saveFile(part, uploadDir);
            ProductImage img = new ProductImage();
            img.setProduct(product);
            img.setImageUrl("/uploads/products/" + fileName);
            img.setMain(isFirst);
            productDAO.saveImage(img);
            isFirst = false;
        }

        resp.sendRedirect(req.getContextPath() + "/admin/products?success=edit");
    }

    // ── DELETE ───────────────────────────────────────────────────────

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp, String uploadDir)
            throws Exception {
        long id = Long.parseLong(req.getParameter("id"));

        if (productDAO.hasOrders(id)) {
            productDAO.deactivate(id);
        } else {
            List<ProductImage> images = productDAO.findImagesByProductId(id);
            for (ProductImage img : images) {
                new File(uploadDir + "/" +
                        img.getImageUrl().replace("/uploads/products/", "")).delete();
                productDAO.deleteImage(img.getId());
            }
            EntityManager em = JPAUtil.getEntityManager();
            try {
                em.getTransaction().begin();
                Product managed = em.find(Product.class, id);
                if (managed != null) em.remove(managed);
                em.getTransaction().commit();
            } catch (Exception e) {
                if (em.getTransaction().isActive()) em.getTransaction().rollback();
                throw e;
            } finally {
                em.close();
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/products?success=delete");
    }

    // ── Helpers ──────────────────────────────────────────────────────

    private List<Part> getValidImageParts(HttpServletRequest req) throws Exception {
        return req.getParts().stream()
                .filter(p -> "images".equals(p.getName())
                        && p.getSubmittedFileName() != null
                        && !p.getSubmittedFileName().isEmpty()
                        && p.getSize() > 0)
                .collect(Collectors.toList());
    }

    private String saveFile(Part part, String uploadDir) throws IOException {
        String original = part.getSubmittedFileName();
        String ext = original.substring(original.lastIndexOf('.'));
        String fileName = java.util.UUID.randomUUID().toString() + ext;
        part.write(uploadDir + "/" + fileName);
        return fileName;
    }
}
