<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments/admin] 검색 · 초기화 버튼 그룹 (검색 카드 맨 아래)
  <jsp:include page="/layout/fragments/admin/searchButtons.jsp"></jsp:include>
  ★ 정보 (DB 값 자리, data-field) : 없음
  ☆ 고정 글자 : 검색, 초기화
--%>
		<div class="search-buttons">
			<button type="button" class="btn btn-dark">검색</button>
			<button type="button" class="btn btn-line">초기화</button>
		</div>
