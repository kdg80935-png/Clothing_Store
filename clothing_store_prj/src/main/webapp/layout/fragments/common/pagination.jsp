<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 페이지 번호 ( < 1 2 3 4 5 > ) : 사용자 · 관리자 공용
  <jsp:include page="../../layout/fragments/common/pagination.jsp"><jsp:param name="current" value="3"/></jsp:include>
  바꿀 수 있는 값 : pages (번호 개수, 기본 5) / current (지금 페이지, 기본 1)
  (이름이 total 이 아니라 pages 인 이유 : 목록 카드의 total(총 건수) param 과 겹치지 않게)
  ★ 정보 (DB 값 자리, data-field) : 없음
  ☆ 고정 글자 : ‹ ›
--%>
		<nav class="page-nums">
			<a href="javascript:void(0)">&lsaquo;</a>
			<c:forEach var="i" begin="1" end="${empty param.pages ? '5' : param.pages}">
			<a href="javascript:void(0)" class="${i eq (empty param.current ? '1' : param.current) ? 'on' : ''}">${i}</a>
			</c:forEach>
			<a href="javascript:void(0)">&rsaquo;</a>
		</nav>
