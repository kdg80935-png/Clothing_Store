<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [cards] 주문내역 카드
  <jsp:include page="../../layout/cards/user/orderCard.jsp">
    <jsp:param name="date" value="2026.12.20"/>
    <jsp:param name="img" value="shoes/shoes05.png"/>
    <jsp:param name="brand" value="닥터마틴"/>
    <jsp:param name="name" value="에이프릴 첼시 부츠"/>
    <jsp:param name="option" value="블랙 / 260"/>
    <jsp:param name="qty" value="1"/>
    <jsp:param name="price" value="118,150원"/>
    <jsp:param name="status" value="배송중"/>
  </jsp:include>
  status 에 맞는 버튼만 보임 (기본 배송완료)
    배송준비중 : 주문 취소 / 배송중 : 배송 조회 / 배송완료 : 반품 신청, 구매확정 / 구매확정 : 리뷰 쓰기
  버튼 전부 숨기기 : <jsp:param name="hideButtons" value="true"/>
  ★ 정보 (DB 값 자리, data-field) : orderNo, orderDate, productImage, brand, productName, option, quantity, price, status
  ☆ 고정 글자 : 주문, 주문상세 ›, 상태별 버튼 (주문 취소 · 배송 조회 · 반품 신청 · 구매확정 · 리뷰 쓰기)
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="st" value="${empty param.status ? '배송완료' : param.status}"/>
		<div class="order-card" data-field="orderNo">
			<div class="head">
				<span><span data-field="orderDate">${empty param.date ? '날짜' : param.date}</span> 주문</span>
				<a href="javascript:void(0)" class="small text-gray fw-normal">주문상세 &rsaquo;</a>
			</div>
			<div class="body">
				<div class="thumb"><img data-field="productImage" src="${pageContext.request.contextPath}/layout/common/images/${empty param.img ? 'no_image.svg' : 'product/'}${param.img}" alt=""></div>
				<div class="flex-fill small">
					<div class="fw-bold"><span data-field="brand">${empty param.brand ? '브랜드' : param.brand}</span></div>
					<div><span data-field="productName">${empty param.name ? '상품명' : param.name}</span></div>
					<div class="text-gray"><span data-field="option">${empty param.option ? '사이즈' : param.option}</span> · <span data-field="quantity">${empty param.qty ? '1' : param.qty}</span>개</div>
					<div class="fw-bold mt-1"><span data-field="price">${empty param.price ? '가격' : param.price}</span></div>
				</div>
				<div class="status" data-field="status">${st}</div>
				<div class="btns ${param.hideButtons eq 'true' ? 'd-none' : ''}">
					<button type="button" class="btn btn-line btn-xs ${st eq '배송준비중' ? '' : 'd-none'}">주문 취소</button>
					<button type="button" class="btn btn-line btn-xs ${st eq '배송중' ? '' : 'd-none'}">배송 조회</button>
					<button type="button" class="btn btn-line btn-xs ${st eq '배송완료' ? '' : 'd-none'}">반품 신청</button>
					<button type="button" class="btn btn-dark btn-xs ${st eq '배송완료' ? '' : 'd-none'}">구매확정</button>
					<button type="button" class="btn btn-dark btn-xs ${st eq '구매확정' ? '' : 'd-none'}" data-bs-toggle="modal" data-bs-target="#reviewWriteModal">리뷰 쓰기</button>
				</div>
			</div>
		</div>
