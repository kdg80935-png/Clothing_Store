<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [cards/admin] 목록 카드 : 제목 + 총 N건 + 표 (열 · 행 자유) + 페이지 번호
  <jsp:include page="../../layout/cards/admin/listCard.jsp">
    <jsp:param name="title" value="주문 목록"/>
    <jsp:param name="total" value="2"/>
    <jsp:param name="headers" value="주문번호|주문일|주문자|상품|결제금액|상태|관리"/>
    <jsp:param name="row1" value="202612180001|2026.12.18|test|img:bottom/bottom02.png|29,500원|badge:결제완료|btn:상세"/>
    <jsp:param name="row2" value="202612170003|2026.12.17|user02|img:shoes/shoes01.png|208,080원|badge:배송중|btn:상세"/>
  </jsp:include>
  - 열 : headers 에 | 로 구분해서 원하는 만큼 (열 추가 · 삭제 · 글자 바꾸기)
  - 행 : row1 ~ row10, 칸 수는 headers 와 같게
  - 칸 모양 : img:경로 -> 상품 사진 (img: 만 쓰면 사진 없음) / badge:글자 -> 회색 뱃지 / btn:글자 -> 버튼 / 빈 칸은 - 
  - 체크박스 열 빼기 : check = false
  - headers 를 안 넘기면 열1 ~ 열6 자리 표시가 나옴
  ★ 정보 (DB 값 자리, data-field) : totalCount, list (행 = DB 목록 개수만큼, 지금은 row1~10 param)
  ☆ 고정 글자 : 열 이름 (headers param)
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="useCheck" value="${param.check ne 'false'}"/>
		<div class="adm-card">
			<div class="d-flex justify-content-between align-items-center mb-3">
				<h5 class="m-0">${empty param.title ? '목록' : param.title} <span class="small text-gray fw-normal ms-1">총 <span data-field="totalCount">${empty param.total ? '0' : param.total}</span>건</span></h5>
			</div>
			<table class="adm-table">
				<thead>
					<tr>
						<c:if test="${useCheck}"><th><input type="checkbox" class="form-check-input" title="전체 선택" onclick="var c=this.checked; this.closest('table').querySelectorAll('tbody input[type=checkbox]').forEach(function(x){ x.checked=c; });"></th></c:if>
						<c:forTokens var="h" items="${empty param.headers ? '열1|열2|열3|열4|열5|열6' : param.headers}" delims="|"><th>${h}</th></c:forTokens>
					</tr>
				</thead>
				<tbody data-field="list">
					<c:forEach var="n" begin="1" end="10">
						<c:set var="key" value="row${n}"/>
						<c:set var="row" value="${param[key]}"/>
						<c:if test="${empty param.headers}">
							<c:set var="row" value="${n le 3 ? '값|값|값|값|값|값' : ''}"/>
						</c:if>
						<c:if test="${not empty row}">
						<tr>
							<c:if test="${useCheck}"><td><input type="checkbox" class="form-check-input"></td></c:if>
							<c:forTokens var="cell" items="${row}" delims="|">
							<td><c:choose>
								<c:when test="${fn:startsWith(cell, 'img:')}"><span class="thumb"><img src="${pageContext.request.contextPath}/layout/common/images/${empty fn:substringAfter(cell, 'img:') ? 'no_image.svg' : 'product/'}${fn:substringAfter(cell, 'img:')}" alt=""></span></c:when>
								<c:when test="${fn:startsWith(cell, 'badge:')}"><span class="badge-gray">${fn:substringAfter(cell, 'badge:')}</span></c:when>
								<c:when test="${fn:startsWith(cell, 'btn:')}"><button type="button" class="btn btn-line btn-xs">${fn:substringAfter(cell, 'btn:')}</button></c:when>
								<c:when test="${cell eq '-'}"></c:when>
								<c:otherwise>${cell}</c:otherwise>
							</c:choose></td>
							</c:forTokens>
						</tr>
						</c:if>
					</c:forEach>
				</tbody>
			</table>
			<jsp:include page="/layout/fragments/common/pagination.jsp"></jsp:include>
		</div>
