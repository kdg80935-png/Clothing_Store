<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [cards/admin] 요약 박스 카드 그룹 (한 줄 4칸) : 대시보드, 정산
  <jsp:include page="../../layout/cards/admin/summaryBoxes.jsp">
    <jsp:param name="label1" value="이번 달 정산 예정"/> <jsp:param name="value1" value="12,400,000원"/> <jsp:param name="sub1" value="12.31 지급"/>
    ... label2~4 / value2~4 / sub2~4
  </jsp:include>
  - label 을 하나라도 넘기면 넘긴 칸만 보임 (3칸만 쓰고 싶으면 label1~3 만)
  ★ 정보 (DB 값 자리, data-field) : value1~4 (숫자), sub1~4 (비교 문구)
  ☆ 고정 글자 : 없음 (label1~4 는 화면마다 param, 기본 타이틀1~4)
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="useDefault" value="${empty param.label1 and empty param.label2 and empty param.label3 and empty param.label4}"/>
		<div class="summary-boxes">
			<div class="${empty param.label1 and not useDefault ? 'd-none' : ''}"><div class="label">${useDefault ? '타이틀1' : param.label1}</div><div class="value" data-field="value1">${useDefault ? '0' : param.value1}</div><div class="sub">${useDefault ? '' : param.sub1}</div></div>
			<div class="${empty param.label2 and not useDefault ? 'd-none' : ''}"><div class="label">${useDefault ? '타이틀2' : param.label2}</div><div class="value" data-field="value2">${useDefault ? '0' : param.value2}</div><div class="sub">${useDefault ? '' : param.sub2}</div></div>
			<div class="${empty param.label3 and not useDefault ? 'd-none' : ''}"><div class="label">${useDefault ? '타이틀3' : param.label3}</div><div class="value" data-field="value3">${useDefault ? '0' : param.value3}</div><div class="sub">${useDefault ? '' : param.sub3}</div></div>
			<div class="${empty param.label4 and not useDefault ? 'd-none' : ''}"><div class="label">${useDefault ? '타이틀4' : param.label4}</div><div class="value" data-field="value4">${useDefault ? '0' : param.value4}</div><div class="sub">${useDefault ? '' : param.sub4}</div></div>
		</div>
