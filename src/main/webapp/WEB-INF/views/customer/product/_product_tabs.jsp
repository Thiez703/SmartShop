<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!-- Detail Tabs -->
<div class="detail-tabs">
    <ul class="nav nav-tabs" id="detailTabs" role="tablist">
        <li class="nav-item"><button class="nav-link active" data-bs-toggle="tab" data-bs-target="#tabDesc">Mô tả</button></li>
        <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabReview">
            Đánh giá (${totalReviews > 0 ? totalReviews : 0})
        </button></li>
    </ul>
    <div class="tab-content">
        <!-- Tab Mô tả -->
        <div class="tab-pane fade show active" id="tabDesc">
            <c:choose>
                <c:when test="${not empty product.description}">
                    <p style="font-size:14px;line-height:1.9;color:var(--text);">${product.description}</p>
                </c:when>
                <c:otherwise>
                    <p style="font-size:14px;color:var(--text-muted);">Chưa có mô tả cho sản phẩm này.</p>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Tab Đánh giá -->
        <div class="tab-pane fade" id="tabReview">
            <c:choose>
                <c:when test="${not empty reviews}">
                    <!-- Tổng quan đánh giá -->
                    <div class="review-overview">
                        <div class="review-score">
                            <div class="score">${avgRating}</div>
                            <div class="star-row">
                                <c:forEach begin="1" end="5" var="star">
                                    <c:choose>
                                        <c:when test="${star <= avgRating}"><i class="bi bi-star-fill"></i></c:when>
                                        <c:when test="${star - 0.5 <= avgRating}"><i class="bi bi-star-half"></i></c:when>
                                        <c:otherwise><i class="bi bi-star"></i></c:otherwise>
                                    </c:choose>
                                </c:forEach>
                            </div>
                            <div class="total">${totalReviews} đánh giá</div>
                        </div>
                        <div class="review-bars">
                            <div class="review-bar-row"><span>5</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct5}%"></div></div><span class="pct">${pct5}%</span></div>
                            <div class="review-bar-row"><span>4</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct4}%"></div></div><span class="pct">${pct4}%</span></div>
                            <div class="review-bar-row"><span>3</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct3}%"></div></div><span class="pct">${pct3}%</span></div>
                            <div class="review-bar-row"><span>2</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct2}%"></div></div><span class="pct">${pct2}%</span></div>
                            <div class="review-bar-row"><span>1</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct1}%"></div></div><span class="pct">${pct1}%</span></div>
                        </div>
                    </div>
                    <!-- Danh sách đánh giá -->
                    <c:forEach var="review" items="${reviews}">
                        <div class="review-item">
                            <div class="d-flex align-items-center gap-3 mb-2">
                                <div class="review-avatar">${fn:substring(review.user.fullname, 0, 1)}</div>
                                <div>
                                    <div class="review-name">${review.user.fullname}</div>
                                    <div class="review-stars">
                                        <c:forEach begin="1" end="5" var="s">
                                            <c:choose>
                                                <c:when test="${s <= review.rating}"><i class="bi bi-star-fill"></i></c:when>
                                                <c:otherwise><i class="bi bi-star"></i></c:otherwise>
                                            </c:choose>
                                        </c:forEach>
                                    </div>
                                </div>
                                <span class="review-date ms-auto">${review.createdAt}</span>
                            </div>
                            <div class="review-text">${review.comment}</div>
                            <c:if test="${not empty review.images}">
                                <div class="review-img-row">
                                    <c:forEach var="rImg" items="${review.images}">
                                        <img src="${ctx}${rImg.imageUrl}" alt="review-img" class="review-img-thumb"
                                             style="width: 72px; height: 72px; object-fit: cover; border-radius: 6px; border: 1px solid var(--border);"
                                             onerror="this.onerror=null;this.src='${noImg}'">
                                    </c:forEach>
                                </div>
                            </c:if>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <p class="text-center py-4" style="color:var(--text-muted);font-size:14px;">
                        <i class="bi bi-chat-square me-2"></i>Chưa có đánh giá nào cho sản phẩm này.
                    </p>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>