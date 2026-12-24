<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [cards/admin] 검색 카드 : 기간 / 라디오 줄 2개 / 검색어 + 검색·초기화 버튼
  <jsp:include page="../../layout/cards/admin/searchCard.jsp">
    <jsp:param name="periodLabel" value="주문일"/>
    <jsp:param name="radio1Label" value="주문상태"/>
    <jsp:param name="radio1Items" value="전체|결제완료|배송준비중|배송중|배송완료"/>
    <jsp:param name="radio2Label" value="결제수단"/>
    <jsp:param name="radio2Items" value="전체|카드|계좌이체"/>
    <jsp:param name="keywordItems" value="주문번호|주문자|상품명"/>
  </jsp:include>
  - 카테고리 줄 (대분류 · 중분류 셀렉트) : <jsp:param name="category" value="true"/>  (상품 목록)
  - 줄 숨기기 : 그 줄 Label 값을 none 으로 (예 : periodLabel = none)
  - radio2 는 Label 을 넘겨야 보임
  ★ 정보 (DB 값 자리, data-field) : 없음 (검색 조건 입력칸)
  ☆ 고정 글자 : 기간 버튼 (오늘 · 7일 · 1개월 · 3개월 · 1년), 검색어 / 줄 제목 · 항목은 param
  날짜 칸 : 평소엔 시작일 / 종료일 글자, 누르면 날짜 달력 (type 이 text -> date 로 바뀜)
--%>
		<c:set var="periodLabel" value="${empty param.periodLabel ? '기간' : param.periodLabel}"/>
		<c:set var="r1Label" value="${empty param.radio1Label ? '항목1' : param.radio1Label}"/>
		<c:set var="keywordItems" value="${empty param.keywordItems ? '검색 조건1|검색 조건2' : param.keywordItems}"/>
		<div class="adm-card">
			<table class="adm-form w-100">
				<tr class="${periodLabel eq 'none' ? 'd-none' : ''}">
					<th>${periodLabel}</th>
					<td class="d-flex flex-wrap gap-1 align-items-center">
						<!-- 기간 버튼 : 라디오 (누르면 누른 버튼이 진하게) -->
						<c:forTokens var="pd" items="오늘|7일|1개월|3개월|1년" delims="|" varStatus="ps">
						<input type="radio" class="btn-check" name="period" id="period${ps.index}" value="${pd}" ${ps.index eq 1 ? 'checked' : ''}><label class="period-btn" for="period${ps.index}">${pd}</label>
						</c:forTokens>
						<input type="text" placeholder="시작일" onfocus="this.type='date'" onblur="if(!this.value)this.type='text'" class="form-control form-control-sm ms-2" style="width:150px"> ~
						<input type="text" placeholder="종료일" onfocus="this.type='date'" onblur="if(!this.value)this.type='text'" class="form-control form-control-sm" style="width:150px">
					</td>
				</tr>
				<tr class="${param.category eq 'true' ? '' : 'd-none'}">
					<th>카테고리</th>
					<td class="d-flex gap-2">
						<select class="form-select form-select-sm" style="width:150px" data-field="categoryNo"><option>대분류 전체</option><option>상의</option><option>하의</option><option>신발</option></select>
						<select class="form-select form-select-sm" style="width:150px" data-field="subCategory"><option>중분류 전체</option></select>
					</td>
				</tr>
				<tr class="${r1Label eq 'none' ? 'd-none' : ''}">
					<th>${r1Label}</th>
					<td>
						<c:forTokens var="it" items="${empty param.radio1Items ? '전체|선택1|선택2|선택3' : param.radio1Items}" delims="|" varStatus="vs">
						<div class="form-check form-check-inline"><input class="form-check-input" type="radio" name="radio1" id="radio1_${vs.index}" ${vs.first ? 'checked' : ''}><label class="form-check-label" for="radio1_${vs.index}">${it}</label></div>
						</c:forTokens>
					</td>
				</tr>
				<tr class="${empty param.radio2Label or param.radio2Label eq 'none' ? 'd-none' : ''}">
					<th>${param.radio2Label}</th>
					<td>
						<c:forTokens var="it" items="${param.radio2Items}" delims="|" varStatus="vs">
						<div class="form-check form-check-inline"><input class="form-check-input" type="radio" name="radio2" id="radio2_${vs.index}" ${vs.first ? 'checked' : ''}><label class="form-check-label" for="radio2_${vs.index}">${it}</label></div>
						</c:forTokens>
					</td>
				</tr>
				<tr class="${keywordItems eq 'none' ? 'd-none' : ''}">
					<th>검색어</th>
					<td class="d-flex gap-2">
						<select class="form-select form-select-sm" style="width:130px">
							<c:forTokens var="it" items="${keywordItems}" delims="|"><option>${it}</option></c:forTokens>
						</select>
						<input type="text" class="form-control form-control-sm" style="max-width:360px" placeholder="검색어 입력">
					</td>
				</tr>
			</table>
			<jsp:include page="/layout/fragments/admin/searchButtons.jsp"></jsp:include>
		</div>
