<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 위배너 : 로고 / 마이페이지 / 관심 / 장바구니 / 로그인·로그아웃
  <jsp:include page="../../layout/fragments/user/naviBar.jsp"></jsp:include>
  바꿀 수 있는 값 (jsp:param)
    hideMenu = true  : 메뉴 숨기기 (로그인 · 회원가입 · 찾기 화면)
    login    = true  : 로그인 상태 (로그인 숨기고 로그아웃 보임)
    menu     = 마이페이지 / 관심 / 장바구니 : 지금 페이지 메뉴 진하게 + 밑줄
    category = true  : 로고 왼쪽에 ☰ 버튼 + 카테고리 메뉴(categoryMenu.jsp) 같이 넣기 (홈)
  ★ 정보 (DB 값 자리, data-field) : 로그인 여부 (login param, 백엔드에서 세션)
  ☆ 고정 글자 : 메뉴 글자 (마이페이지 · 관심 · 장바구니 · 로그인 · 로그아웃)
--%>
		<nav class="site-header">
			<div class="site-container">
				<div class="d-flex align-items-center gap-3">
				<c:if test="${param.category eq 'true'}">
				<button type="button" class="cat-btn" data-bs-toggle="offcanvas" data-bs-target="#categoryMenu" aria-label="카테고리 열기"><svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M3 6h18M3 12h18M3 18h18"/></svg></button>
				</c:if>
				<a class="site-logo" href="${pageContext.request.contextPath}/pages/user/main.jsp"><img src="${pageContext.request.contextPath}/layout/common/images/logo.svg" alt="입고"></a>
				</div>
				<ul class="nav site-menu ${param.hideMenu eq 'true' ? 'd-none' : ''}">
					<li class="nav-item"><a class="nav-link ${param.menu eq '마이페이지' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/user/mypage.jsp">마이페이지</a></li>
					<li class="nav-item"><a class="nav-link ${param.menu eq '관심' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/user/wishList.jsp">관심</a></li>
					<li class="nav-item"><a class="nav-link ${param.menu eq '장바구니' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/user/cart.jsp">장바구니</a></li>
					<li class="nav-item ${param.login eq 'true' ? 'd-none' : ''}"><a class="nav-link" href="${pageContext.request.contextPath}/pages/user/login.jsp">로그인</a></li>
					<li class="nav-item ${param.login ne 'true' ? 'd-none' : ''}"><a class="nav-link" href="${pageContext.request.contextPath}/pages/user/main.jsp">로그아웃</a></li>
				</ul>
			</div>
		</nav>
		<c:if test="${param.category eq 'true'}">
		<jsp:include page="/layout/fragments/user/categoryMenu.jsp"></jsp:include>
		</c:if>
