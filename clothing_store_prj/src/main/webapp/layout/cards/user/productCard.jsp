<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [cards] 상품 카드 : 이미지 / 브랜드 / 상품명 / 할인율 / 가격 / 관심 / 리뷰 / 하트(숨기기)
  <div class="product-grid">   (한 줄 6개)
    <jsp:include page="../../layout/cards/user/productCard.jsp">
      <jsp:param name="img" value="shoes/shoes01.png"/>     common/images/product 안 경로
      <jsp:param name="brand" value="킨치"/>
      <jsp:param name="name" value="BILLE 877 (a)"/>
      <jsp:param name="rate" value="28%"/>                   할인 없으면 안 넘기면 됨
      <jsp:param name="price" value="208,080원"/>
      <jsp:param name="wish" value="1,204"/>
      <jsp:param name="review" value="312"/>
      <jsp:param name="heart" value="true"/>                 하트 보이기 (관심상품 화면)
    </jsp:include>
  </div>
  ★ 정보 (DB 값 자리, data-field) : productImage, brand, productName, discountRate, salePrice, wishCount, reviewCount, wished(하트)
  ☆ 고정 글자 : 관심, 리뷰, 원
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="rate" value="${empty param.name ? '할인율' : param.rate}"/>
		<a href="javascript:void(0)" class="product-card">
			<div class="thumb">
				<img data-field="productImage" src="${pageContext.request.contextPath}/layout/common/images/${empty param.img ? 'no_image.svg' : 'product/'}${param.img}" alt="">
				<span data-field="wished" class="heart ${param.heart eq 'true' ? '' : 'd-none'}">&#9829;</span>
			</div>
			<div class="brand"><span data-field="brand">${empty param.brand ? '브랜드' : param.brand}</span></div>
			<div class="name"><span data-field="productName">${empty param.name ? '상품명' : param.name}</span></div>
			<div class="price"><span data-field="discountRate" class="rate ${empty rate or rate eq 'none' ? 'd-none' : ''}">${rate}</span><span data-field="salePrice">${empty param.price ? '가격' : param.price}</span></div>
			<div class="meta">관심 <span data-field="wishCount">${empty param.wish ? '0' : param.wish}</span> · 리뷰 <span data-field="reviewCount">${empty param.review ? '0' : param.review}</span></div>
		</a>
