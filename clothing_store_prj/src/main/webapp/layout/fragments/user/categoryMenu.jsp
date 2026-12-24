<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  [fragments] 카테고리 메뉴 : 왼쪽에서 열리는 사이드메뉴 (Bootstrap offcanvas)
  위배너 ☰ 버튼으로 열림 → naviBar 에 <jsp:param name="category" value="true"/> 주면 버튼 + 이 메뉴가 같이 들어감
  (따로 쓸 때) <jsp:include page="../../layout/fragments/user/categoryMenu.jsp"></jsp:include>
               여는 버튼 : <button type="button" data-bs-toggle="offcanvas" data-bs-target="#categoryMenu">☰</button>
  바꿀 수 있는 값
    groups = 상의|하의|신발   왼쪽 대분류 ( | 로 구분 )
  ★ 정보 (DB 값 자리, data-field) : subCategoryList (대분류마다 중분류 목록 : 대표 사진 1장 + 중분류 이름)
     예) 상의 → 후드 · 긴소매 티셔츠 · 반소매 티셔츠 · 니트 : 같은 중분류 상품은 묶어서 하나만 보여주기
     (mybatis : 중분류별 group by → 대표 상품 사진 1장)
  ☆ 고정 글자 : 카테고리, 전체보기, 아래 메뉴 (마이페이지 · 관심상품 · 장바구니)
  기본 화면 : 사진 없음 아이콘 + "중분류" 자리 표시
--%>
		<div class="offcanvas offcanvas-start cat-menu" tabindex="-1" id="categoryMenu" aria-labelledby="categoryMenuLabel">
			<div class="offcanvas-header">
				<h5 class="offcanvas-title" id="categoryMenuLabel">카테고리</h5>
				<button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="닫기"></button>
			</div>
			<div class="offcanvas-body">
				<!-- 왼쪽 : 대분류 -->
				<div class="nav flex-column cat-groups" role="tablist">
					<c:forTokens var="g" items="${empty param.groups ? '상의|하의|신발' : param.groups}" delims="|" varStatus="st">
					<button type="button" class="nav-link ${st.first ? 'active' : ''}" data-bs-toggle="pill" data-bs-target="#catPane${st.index}" role="tab">${g}</button>
					</c:forTokens>
				</div>
				<!-- 오른쪽 : 고른 대분류의 중분류 (대표 사진 + 이름) -->
				<div class="tab-content flex-fill">
					<c:forTokens var="g" items="${empty param.groups ? '상의|하의|신발' : param.groups}" delims="|" varStatus="st">
					<div class="tab-pane fade ${st.first ? 'show active' : ''}" id="catPane${st.index}" role="tabpanel">
						<div class="d-flex justify-content-between align-items-center mb-3">
							<b>${g}</b>
							<a href="${pageContext.request.contextPath}/pages/user/productList.jsp" class="small text-gray">전체보기</a>
						</div>
						<!-- 중분류 개수만큼 반복 -->
						<div class="cat-items" data-field="subCategoryList">
							<c:forEach begin="1" end="4">
							<a href="${pageContext.request.contextPath}/pages/user/productList.jsp" class="cat-item">
								<div class="thumb"><img src="${pageContext.request.contextPath}/layout/common/images/no_image.svg" alt=""></div>
								<span>중분류</span>
							</a>
							</c:forEach>
						</div>
					</div>
					</c:forTokens>
				</div>
			</div>
			<div class="cat-foot">
				<a href="${pageContext.request.contextPath}/pages/user/mypage.jsp">마이페이지</a>
				<a href="${pageContext.request.contextPath}/pages/user/wishList.jsp">관심상품</a>
				<a href="${pageContext.request.contextPath}/pages/user/cart.jsp">장바구니</a>
			</div>
		</div>
