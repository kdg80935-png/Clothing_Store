<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 주문 상태 요약
  <jsp:include page="../../layout/fragments/user/orderSummary.jsp"><jsp:param name="count" value="0|2|1|5|0"/></jsp:include>
  바꿀 수 있는 값
    labels = 배송 준비중|배송중|배송 완료|구매확정|취소 · 반품
    count  = 1|1|1|4|1   (labels 와 같은 순서, 같은 개수)
  ★ 정보 (DB 값 자리, data-field) : statusCount (상태별 주문 개수)
  ☆ 고정 글자 : 상태 이름 (labels param 으로 바꿀 수는 있음)
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="counts" value="${fn:split(empty param.count ? '0|0|0|0|0' : param.count, '|')}"/>
		<div class="order-summary" style="grid-template-columns:repeat(${fn:length(fn:split(empty param.labels ? '배송 준비중|배송중|배송 완료|구매확정|취소 · 반품' : param.labels, '|'))}, minmax(0,1fr))">
			<c:forTokens var="lb" items="${empty param.labels ? '배송 준비중|배송중|배송 완료|구매확정|취소 · 반품' : param.labels}" delims="|" varStatus="st">
			<div><div class="label">${lb}</div><div class="count" data-field="statusCount">${counts[st.index]}</div></div>
			</c:forTokens>
		</div>
