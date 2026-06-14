<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="card-box">
    <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Tên danh mục</th>
                    <th>Mô tả</th>
                    <th style="text-align:center;">Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="cat" items="${categories}" varStatus="st">
                <tr>
                    <td style="color:var(--text-muted);">${st.count}</td>
                    <td><strong><c:out value="${cat.name}"/></strong></td>
                    <td style="color:var(--text-muted);max-width:420px;">
                        <c:out value="${cat.description}"/>
                    </td>
                    <td style="text-align:center;white-space:nowrap;">
                        <button class="btn-icon-edit"
                                data-bs-toggle="modal"
                                data-bs-target="#editModal"
                                data-id="${cat.id}"
                                data-name="${cat.name}"
                                onclick="fillEdit(this, ${cat.id})"
                                title="Sửa">
                            <i class="bi bi-pencil-square"></i>
                        </button>
                        <form method="post"
                                action="${pageContext.request.contextPath}/admin/categories"
                                accept-charset="UTF-8"
                                style="display:inline;"
                                onsubmit="return confirm('Xóa danh mục «${cat.name}»?')">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="${cat.id}">
                            <button type="submit" class="btn-icon-del" title="Xóa">
                                <i class="bi bi-trash3"></i>
                            </button>
                        </form>
                        <%-- Hidden desc for JS read --%>
                        <span class="d-none" id="cat-desc-${cat.id}"><c:out value="${cat.description}"/></span>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty categories}">
                <tr>
                    <td colspan="4" class="text-center py-5" style="color:var(--text-muted);">
                        <i class="bi bi-inbox" style="font-size:36px;"></i>
                        <div class="mt-2">Chưa có danh mục nào.</div>
                    </td>
                </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>