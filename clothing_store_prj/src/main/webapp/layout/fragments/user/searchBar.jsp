<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 검색창 + 메뉴 탭
  검색창을 누르면 최근 검색어 + 검색 결과 패널과 어두운 배경이 보임 (CSS 만)
  <jsp:include page="../../layout/fragments/user/searchBar.jsp"><jsp:param name="tab" value="전체상품"/></jsp:include>
  바꿀 수 있는 값
    tabs   = 홈|전체상품                메뉴 글자 ( | 로 구분 )
             전체 상품 화면 : 전체|상의|하의|신발
    tab    = 전체상품                   진하게 보일 메뉴 (기본 : 첫 번째, none 이면 없음)
    링크 : 홈 → 홈, 전체상품 · 전체 → 전체 상품
           상의 · 하의 · 신발 (그 밖의 탭) → 전체 상품?cat=상의 (누른 탭이 진하게, 백엔드는 cat 값으로 상품 걸러서 select)
    recent = 니트|후드 집업|로퍼          최근 검색어
  ★ 정보 (DB 값 자리, data-field) : searchResult (검색 결과 상품 : 사진, 브랜드, 상품명, 가격) / 최근 검색어는 브라우저 저장 (recent param)
  ☆ 고정 글자 : 최근 검색어, 전체 삭제, 검색 결과, placeholder, 메뉴 탭(tabs param)
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="tabs" value="${empty param.tabs ? '홈|전체상품' : param.tabs}"/>
		<div class="site-container">
		<div class="search-area">
			<form class="search-bar" role="search" onsubmit="return false;">
				<svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
				<input class="form-control" type="search" placeholder="브랜드, 상품명, 모델번호 등" aria-label="Search">
			</form>
			<!-- 펼침 패널 : 최근 검색어 + 검색 결과 -->
			<div class="search-panel">
				<div class="d-flex justify-content-between">
					<h6>최근 검색어</h6>
					<a href="javascript:void(0)" class="text-gray small">전체 삭제</a>
				</div>
				<div class="d-flex flex-wrap gap-2 mb-4">
					<c:forTokens var="word" items="${empty param.recent ? '니트|후드 집업|로퍼' : param.recent}" delims="|">
					<button type="button" class="recent-word">${word} &times;</button>
					</c:forTokens>
				</div>
				<h6>검색 결과</h6>
				<!-- 검색 결과 : 검색한 상품 개수만큼 반복 -->
				<div class="row g-3" data-field="searchResult">
					<div class="col-6 d-flex gap-3 align-items-center">
						<div class="thumb" style="width:56px;height:56px"><img src="${pageContext.request.contextPath}/layout/common/images/no_image.svg" alt=""></div>
						<div><div class="fw-bold small">브랜드</div><div class="small text-gray">상품명</div><div class="fw-bold">가격</div></div>
					</div>
				</div>
			</div>
			<div class="search-dim"></div>
		</div>
			<ul class="nav home-tabs">
				<c:forTokens var="t" items="${tabs}" delims="|" varStatus="st">
				<c:choose>
				<c:when test="${t eq '홈'}"><c:url var="href" value="/pages/user/main.jsp"/></c:when>
				<c:when test="${t eq '전체상품' or t eq '전체'}"><c:url var="href" value="/pages/user/productList.jsp"/></c:when>
				<c:otherwise><c:url var="href" value="/pages/user/productList.jsp"><c:param name="cat" value="${t}"/></c:url></c:otherwise>
				</c:choose>
				<li class="nav-item"><a class="nav-link ${(empty param.tab and st.first) or param.tab eq t ? 'active' : ''}" href="${href}">${t}</a></li>
				</c:forTokens>
			</ul>
		</div>
