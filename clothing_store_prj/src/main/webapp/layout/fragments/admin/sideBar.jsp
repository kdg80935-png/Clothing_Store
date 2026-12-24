<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments/admin] 관리자 사이드메뉴
  <jsp:include page="../../layout/fragments/admin/sideBar.jsp"><jsp:param name="menu" value="주문 조회"/></jsp:include>
  바꿀 수 있는 값
    menu = 지금 화면 메뉴 글자 그대로 (대시보드 / 상품 목록 / 상품 등록 / 주문 조회 / 회원 조회 / 리뷰 조회 / 신고 관리 / 문의 조회 / 정산 조회)
    name = 관리자 이름 (기본 OOO)
    지금 메뉴 = 회색 바탕 + 진한 글자
  ★ 정보 (DB 값 자리, data-field) : 관리자 이름 (name param, 백엔드에서 세션)
  ☆ 고정 글자 : 메뉴 글자
--%>
		<c:set var="menu" value="${empty param.menu ? '대시보드' : param.menu}"/>
		<nav class="admin-side">
			<div class="side-logo">
				<img src="${pageContext.request.contextPath}/layout/common/images/logo_white.svg" alt="입고">
				<span>${empty param.name ? 'OOO' : param.name}님</span>
			</div>
			<div class="side-group">
				<a class="side-title ${menu eq '대시보드' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/dashboard.jsp">대시보드</a>
			</div>
			<div class="side-group">
				<a class="side-title ${menu eq '상품관리' ? 'active' : ''}" href="javascript:void(0)">상품관리</a>
				<a class="side-sub ${menu eq '상품 목록' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/productList.jsp">상품 목록</a>
				<a class="side-sub ${menu eq '상품 등록' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/productAdd.jsp">상품 등록</a>
			</div>
			<div class="side-group">
				<a class="side-title ${menu eq '주문관리' ? 'active' : ''}" href="javascript:void(0)">주문관리</a>
				<a class="side-sub ${menu eq '주문 조회' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/orderList.jsp">주문 조회</a>
			</div>
			<div class="side-group">
				<a class="side-title ${menu eq '회원관리' ? 'active' : ''}" href="javascript:void(0)">회원관리</a>
				<a class="side-sub ${menu eq '회원 조회' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/memberList.jsp">회원 조회</a>
			</div>
			<div class="side-group">
				<a class="side-title ${menu eq '리뷰관리' ? 'active' : ''}" href="javascript:void(0)">리뷰관리</a>
				<a class="side-sub ${menu eq '리뷰 조회' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/reviewList.jsp">리뷰 조회</a>
				<a class="side-sub ${menu eq '신고 관리' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/reportList.jsp">신고 관리</a>
			</div>
			<div class="side-group">
				<a class="side-title ${menu eq '문의관리' ? 'active' : ''}" href="javascript:void(0)">문의관리</a>
				<a class="side-sub ${menu eq '문의 조회' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/inquiryList.jsp">문의 조회</a>
			</div>
			<div class="side-group">
				<a class="side-title ${menu eq '정산관리' ? 'active' : ''}" href="javascript:void(0)">정산관리</a>
				<a class="side-sub ${menu eq '정산 조회' ? 'active' : ''}" href="${pageContext.request.contextPath}/pages/admin/settlementList.jsp">정산 조회</a>
			</div>
		</nav>
