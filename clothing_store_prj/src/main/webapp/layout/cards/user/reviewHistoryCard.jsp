<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [cards] 리뷰내역 카드
  <jsp:include page="../../layout/cards/user/reviewHistoryCard.jsp">
    <jsp:param name="img" value="acc/acc06.png"/>
    <jsp:param name="name" value="로렐 서클 925 실버 반지"/>
    <jsp:param name="date" value="2026.12.10"/>
    <jsp:param name="content" value="선물용으로 좋아요"/>
  </jsp:include>
  버튼 숨기기 : <jsp:param name="hideButtons" value="true"/>
  ★ 정보 (DB 값 자리, data-field) : reviewNo, productImage, productName, orderDate, content
  ☆ 고정 글자 : 구매, 수정, 삭제
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<div class="history-card" data-field="reviewNo">
			<div class="thumb"><img data-field="productImage" src="${pageContext.request.contextPath}/layout/common/images/${empty param.img ? 'no_image.svg' : 'product/'}${param.img}" alt=""></div>
			<div class="flex-fill small">
				<div class="fw-bold"><span data-field="productName">${empty param.name ? '상품명' : param.name}</span></div>
				<div class="text-gray"><span data-field="orderDate">${empty param.date ? '날짜' : param.date}</span> 구매</div>
				<div class="mt-1"><span data-field="content">${empty param.content ? '리뷰 내용' : param.content}</span></div>
			</div>
			<div class="d-flex gap-2 ${param.hideButtons eq 'true' ? 'd-none' : ''}">
				<button type="button" class="btn btn-line btn-xs" data-bs-toggle="modal" data-bs-target="#reviewWriteModal">수정</button>
				<button type="button" class="btn btn-line btn-xs" data-bs-toggle="modal" data-bs-target="#confirmModal">삭제</button>
			</div>
		</div>
