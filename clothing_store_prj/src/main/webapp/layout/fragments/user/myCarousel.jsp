<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] Carousel : 좌우 동그란 버튼 (홈 배너 · 상품 상세 사진 공용)
  홈 (기본) : <jsp:include page="../../layout/fragments/user/myCarousel.jsp"></jsp:include>
  상품 상세 :
    <jsp:include page="../../layout/fragments/user/myCarousel.jsp">
      <jsp:param name="id" value="productCarousel"/>
      <jsp:param name="width" value="480px"/>
      <jsp:param name="height" value="480px"/>
      <jsp:param name="fit" value="contain"/>
      <jsp:param name="banners" value="product/bottom/bottom02.png|product/bottom/bottom04.png"/>
    </jsp:include>
  바꿀 수 있는 값
    banners = banner1.jpg|banner2.jpg|banner3.jpg   (common/images 안 경로, 개수 자유)
    width   = 폭 (기본 100% : 화면 가득 / 예 480px)
    height  = 높이 (기본 420px)
    fit     = cover (기본 : 칸을 꽉 채우고 넘치는 부분 잘림) / contain (사진 전체가 보이게, 남는 곳 회색)
    id      = 한 화면에 Carousel 2개 이상이면 다르게 (기본 myCarousel)
  ★ 정보 (DB 값 자리, data-field) : 없음
  ☆ 고정 글자 : 없음 (배너 파일 banners param)
--%>
		<c:set var="cid" value="${empty param.id ? 'myCarousel' : param.id}"/>
		<c:set var="imgStyle" value="height:${empty param.height ? '420px' : param.height};object-fit:${empty param.fit ? 'cover' : param.fit}"/>
		<div id="${cid}" class="carousel slide main-banner" data-bs-ride="carousel" style="width:${empty param.width ? '100%' : param.width}">
			<div class="carousel-indicators">
				<c:forTokens var="b" items="${empty param.banners ? 'banner1.jpg|banner2.jpg|banner3.jpg' : param.banners}" delims="|" varStatus="st">
				<button type="button" data-bs-target="#${cid}" data-bs-slide-to="${st.index}" class="${st.first ? 'active' : ''}" aria-label="Slide ${st.count}"></button>
				</c:forTokens>
			</div>
			<div class="carousel-inner">
				<c:forTokens var="b" items="${empty param.banners ? 'banner1.jpg|banner2.jpg|banner3.jpg' : param.banners}" delims="|" varStatus="st">
				<div class="carousel-item ${st.first ? 'active' : ''}"><img src="${pageContext.request.contextPath}/layout/common/images/${b}" alt="" style="${imgStyle}"></div>
				</c:forTokens>
			</div>
			<button class="carousel-control-prev banner-btn" type="button" data-bs-target="#${cid}" data-bs-slide="prev">
				&lsaquo;<span class="visually-hidden">Previous</span>
			</button>
			<button class="carousel-control-next banner-btn" type="button" data-bs-target="#${cid}" data-bs-slide="next">
				&rsaquo;<span class="visually-hidden">Next</span>
			</button>
		</div>
