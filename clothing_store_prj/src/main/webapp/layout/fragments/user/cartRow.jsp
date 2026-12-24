<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 장바구니 상품 행 : 체크박스 / 사진 / 상품명 / 옵션 / 옵션 변경 / 수량 / 가격 / X
  <jsp:include page="../../layout/fragments/user/cartRow.jsp">
    <jsp:param name="img" value="bottom/bottom02.png"/>
    <jsp:param name="brand" value="디미트리블랙"/>
    <jsp:param name="name" value="VLAD 원턱 커브드 트랙 스웻 팬츠"/>
    <jsp:param name="option" value="블랙 / L"/>
    <jsp:param name="qty" value="2"/>
    <jsp:param name="price" value="53,000원"/>
  </jsp:include>
  주문·결제 (버튼 숨김) : <jsp:param name="readonly" value="true"/>
  img : common/images/product 안 경로
  옵션 변경 버튼 -> modals/optionModal.jsp 열림
  ★ 정보 (DB 값 자리, data-field) : cartNo, productImage, brand, productName, option, quantity, price
  ☆ 고정 글자 : 옵션 :, 옵션 변경, 수량 N개
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="ro" value="${param.readonly eq 'true'}"/>
		<div class="cart-row" data-field="cartNo">
			<input type="checkbox" class="form-check-input mt-1 ${ro ? 'd-none' : ''}" checked>
			<div class="thumb"><img data-field="productImage" src="${pageContext.request.contextPath}/layout/common/images/${empty param.img ? 'no_image.svg' : 'product/'}${param.img}" alt=""></div>
			<div class="info">
				<div class="fw-bold"><span data-field="brand">${empty param.brand ? '브랜드' : param.brand}</span></div>
				<div class="small text-gray"><span data-field="productName">${empty param.name ? '상품명' : param.name}</span></div>
				<div class="opt">
					<span>옵션 : <span data-field="option">${empty param.option ? '사이즈' : param.option}</span></span>
					<button type="button" class="btn btn-line btn-xs ${ro ? 'd-none' : ''}" data-bs-toggle="modal" data-bs-target="#optionModal">옵션 변경</button>
				</div>
				<div class="qty ${ro ? 'd-none' : ''}"><button type="button" onclick="var i=this.nextElementSibling; i.value=Math.max(1, (+i.value || 1) - 1)">&minus;</button><input data-field="quantity" type="text" value="${empty param.qty ? '1' : param.qty}" readonly><button type="button" onclick="var i=this.previousElementSibling; i.value=(+i.value || 0) + 1">+</button></div>
				<div class="small text-gray ${ro ? '' : 'd-none'}">수량 <span data-field="quantity">${empty param.qty ? '1' : param.qty}</span>개</div>
			</div>
			<div class="price"><span data-field="price">${empty param.price ? '가격' : param.price}</span></div>
			<button type="button" class="del ${ro ? 'd-none' : ''}" aria-label="삭제">&times;</button>
		</div>
