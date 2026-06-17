<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="row g-4">
    <c:forEach var="cat" items="${categories}" varStatus="st">
        <!-- Assign distinct colors synchronized with project -->
        <c:set var="colorHex" value=""/>
        <c:set var="colorBg" value=""/>
        <c:set var="iconClass" value=""/>
        <c:choose>
            <c:when test="${st.index % 5 == 0}">
                <c:set var="colorHex" value="#F37021"/> <!-- Orange -->
                <c:set var="colorBg" value="rgba(243, 112, 33, 0.06)"/>
                <c:set var="iconClass" value="bi-tags"/>
            </c:when>
            <c:when test="${st.index % 5 == 1}">
                <c:set var="colorHex" value="#0066B3"/> <!-- Blue -->
                <c:set var="colorBg" value="rgba(0, 102, 179, 0.06)"/>
                <c:set var="iconClass" value="bi-grid"/>
            </c:when>
            <c:when test="${st.index % 5 == 2}">
                <c:set var="colorHex" value="#10b981"/> <!-- Green -->
                <c:set var="colorBg" value="rgba(16, 185, 129, 0.06)"/>
                <c:set var="iconClass" value="bi-bookmark"/>
            </c:when>
            <c:when test="${st.index % 5 == 3}">
                <c:set var="colorHex" value="#f59e0b"/> <!-- Yellow -->
                <c:set var="colorBg" value="rgba(245, 158, 11, 0.08)"/>
                <c:set var="iconClass" value="bi-folder2-open"/>
            </c:when>
            <c:otherwise>
                <c:set var="colorHex" value="#8b5cf6"/> <!-- Purple -->
                <c:set var="colorBg" value="rgba(139, 92, 246, 0.06)"/>
                <c:set var="iconClass" value="bi-box-seam"/>
            </c:otherwise>
        </c:choose>

        <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6">
            <div class="card h-100" style="background: ${colorBg}; border: 1px solid rgba(0,0,0,0.05); border-left: 5px solid ${colorHex}; box-shadow: 0 4px 12px rgba(0,0,0,0.04); border-radius: var(--radius-md); transition: transform 0.2s, box-shadow 0.2s;" onmouseover="this.style.transform='translateY(-4px)'; this.style.boxShadow='0 8px 24px rgba(0,0,0,0.08)'" onmouseout="this.style.transform='none'; this.style.boxShadow='0 4px 12px rgba(0,0,0,0.04)'">
                <div class="card-body d-flex flex-column">
                    <!-- Header: Icon & Title -->
                    <div class="d-flex align-items-center gap-3 mb-3">
                        <div style="width: 42px; height: 42px; border-radius: 10px; background: #ffffff; color: ${colorHex}; display: flex; align-items: center; justify-content: center; font-size: 20px; box-shadow: 0 2px 6px rgba(0,0,0,0.05); flex-shrink: 0;">
                            <i class="bi ${iconClass}"></i>
                        </div>
                        <h5 class="card-title fw-bold text-truncate m-0" style="font-size: 16px; color: var(--text-main);" title="${cat.name}">
                            <c:out value="${cat.name}"/>
                        </h5>
                    </div>
                    
                    <!-- Content -->
                    <p class="card-text mb-4" style="font-size: 13.5px; color: #475569; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; flex: 1; line-height: 1.5;">
                        <c:choose>
                            <c:when test="${not empty cat.description}">
                                <c:out value="${cat.description}"/>
                            </c:when>
                            <c:otherwise>
                                <span style="font-style: italic; opacity: 0.6;">(Không có mô tả)</span>
                            </c:otherwise>
                        </c:choose>
                    </p>
                    
                    <!-- Actions -->
                    <div class="d-flex gap-2 pt-3 mt-auto" style="border-top: 1px solid rgba(0,0,0,0.06);">
                        <button class="btn btn-sm w-50" style="background: #ffffff; color: var(--info); font-weight: 600; border: 1px solid rgba(0,0,0,0.05); box-shadow: 0 1px 3px rgba(0,0,0,0.02);"
                                data-bs-toggle="modal"
                                data-bs-target="#editModal"
                                data-id="${cat.id}"
                                data-name="${cat.name}"
                                onclick="fillEdit(this, ${cat.id})">
                            <i class="bi bi-pencil-square me-1"></i>Sửa
                        </button>
                        
                        <a href="${pageContext.request.contextPath}/admin/products?categoryId=${cat.id}" class="btn btn-sm w-50" style="background: #ffffff; color: var(--success); font-weight: 600; border: 1px solid rgba(0,0,0,0.05); box-shadow: 0 1px 3px rgba(0,0,0,0.02); text-decoration: none; display: inline-flex; align-items: center; justify-content: center;">
                            <i class="bi bi-box-seam me-1"></i>Sản phẩm
                        </a>
                        <span class="d-none" id="cat-desc-${cat.id}"><c:out value="${cat.description}"/></span>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>

    <c:if test="${empty categories}">
        <div class="col-12">
            <div class="card card-body text-center py-5 shadow-sm" style="border-radius: var(--radius-md); border: 1px solid var(--border);">
                <i class="bi bi-inbox text-muted" style="font-size:48px;"></i>
                <h5 class="mt-3 text-muted">Chưa có danh mục nào.</h5>
            </div>
        </div>
    </c:if>
</div>