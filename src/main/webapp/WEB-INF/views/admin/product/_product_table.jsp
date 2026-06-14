<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<div class="card-box">
    <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Ảnh</th>
                    <th>Tên sản phẩm</th>
                    <th>Danh mục</th>
                    <th>Giá</th>
                    <th>Tồn kho</th>
                    <th>Trạng thái</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="p" items="${products}" varStatus="st">
                <tr>
                    <td style="color:var(--text-muted);">
                        ${(currentPage - 1) * 10 + st.count}
                    </td>
                    <td>
                        <div class="prod-img-sm">
                            <c:choose>
                                <c:when test="${not empty p.images}">
                                    <img src="${pageContext.request.contextPath}${p.images[0].imageUrl}"
                                         alt="${p.name}">
                                </c:when>
                                <c:otherwise>
                                    <img src="https://placehold.co/40x40/F5F7FA/999?text=SP"
                                         alt="no-img">
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </td>
                    <td>
                        <div class="prod-name-sm"><c:out value="${p.name}"/></div>
                    </td>
                    <td>${p.category.name}</td>
                    <td>
                        <span style="font-weight:600;color:var(--primary);">
                            <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/>₫
                        </span>
                    </td>
                    <td>${p.stockQuantity}</td>
                    <td>
                        <c:choose>
                            <c:when test="${p.active}">
                                <span class="badge-active">Đang bán</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge-inactive">Ngừng bán</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="white-space:nowrap;">
                        <button class="btn-icon-edit"
                                data-bs-toggle="modal"
                                data-bs-target="#editModal"
                                data-id="${p.id}"
                                data-name="${p.name}"
                                data-price="${p.price}"
                                data-stock="${p.stockQuantity}"
                                data-category="${p.category.id}"
                                data-active="${p.active}"
                                onclick="fillEditProduct(this, ${p.id})"
                                title="Sửa">
                            <i class="bi bi-pencil-square"></i>
                        </button>
                        <form method="post"
                                action="${pageContext.request.contextPath}/admin/products"
                                accept-charset="UTF-8"
                                style="display:inline;"
                                onsubmit="return confirm('Xóa / ngừng bán sản phẩm này?')">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="${p.id}">
                            <button type="submit" class="btn-icon-del" title="Xóa">
                                <i class="bi bi-trash3"></i>
                            </button>
                        </form>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty products}">
                <tr>
                    <td colspan="8" class="text-center py-5" style="color:var(--text-muted);">
                        <i class="bi bi-inbox" style="font-size:36px;"></i>
                        <div class="mt-2">Không có sản phẩm nào.</div>
                    </td>
                </tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <%-- ── Pagination ── --%>
    <c:if test="${totalPages > 1}">
    <c:set var="filterQs" value=""/>
    <c:if test="${not empty keyword}"><c:set var="filterQs" value="${filterQs}&keyword=${keyword}"/></c:if>
    <c:if test="${not empty categoryId}"><c:set var="filterQs" value="${filterQs}&categoryId=${categoryId}"/></c:if>
    <c:if test="${not empty status}"><c:set var="filterQs" value="${filterQs}&status=${status}"/></c:if>
    <c:set var="pageBase" value="${pageContext.request.contextPath}/admin/products"/>
    <div class="admin-paging">
        <a href="${pageBase}?page=1${filterQs}"
            class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">|&lt;</a>
        <a href="${pageBase}?page=${currentPage > 1 ? currentPage - 1 : 1}${filterQs}"
            class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">&lt;</a>

        <c:forEach begin="1" end="${totalPages}" var="pg">
            <c:if test="${pg >= currentPage - 2 && pg <= currentPage + 2}">
                <a href="${pageBase}?page=${pg}${filterQs}"
                    class="page-btn-sm ${pg == currentPage ? 'active' : ''}">${pg}</a>
            </c:if>
        </c:forEach>

        <a href="${pageBase}?page=${currentPage < totalPages ? currentPage + 1 : totalPages}${filterQs}"
            class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;</a>
        <a href="${pageBase}?page=${totalPages}${filterQs}"
            class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;|</a>

        <span style="font-size:12px;color:var(--text-muted);margin-left:8px;">
            Trang ${currentPage}/${totalPages}
        </span>
    </div>
    </c:if>
</div>