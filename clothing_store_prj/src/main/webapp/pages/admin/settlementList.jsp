<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[관리자] 정산 조회 : 사이드메뉴(정산 조회) + 바디"
%>
<%
// 한글 param (jsp:param value="장바구니" 등) 이 ??? 로 깨지지 않게 : include 보다 먼저
request.setCharacterEncoding("UTF-8");
%>
<!DOCTYPE html>
<html lang="ko" data-bs-theme="light">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="">
<title>정산 조회 | 입고 관리자</title>
<jsp:include page="../../layout/fragments/common/externalLink.jsp"></jsp:include>
<jsp:include page="../../layout/fragments/common/commonDesign.jsp"></jsp:include>

<style type="text/css">

</style>

<!-- jQuery CDN -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
$(function(){
	
});//ready

</script>
</head>

<body>
	<div class="admin-layout">
		<jsp:include page="../../layout/fragments/admin/sideBar.jsp"><jsp:param name="menu" value="정산 조회"/></jsp:include>
		<main class="admin-body">
			<!-- 바디 : 정산 조회 -->
			<h2 class="fw-bold mb-3">정산 관리</h2>

			<!-- 검색 (검색어 줄 없음) -->
			<jsp:include page="../../layout/cards/admin/searchCard.jsp">
				<jsp:param name="periodLabel" value="정산 기간"/>
				<jsp:param name="radio1Label" value="결제수단"/>
				<jsp:param name="radio1Items" value="전체|신용카드|간편결제"/>
				<jsp:param name="radio2Label" value="정산 상태"/>
				<jsp:param name="radio2Items" value="전체|정산 예정|정산 완료"/>
				<jsp:param name="keywordItems" value="none"/>
			</jsp:include>

			<!-- 요약 -->
			<jsp:include page="../../layout/cards/admin/summaryBoxes.jsp">
				<jsp:param name="label1" value="총 결제금액"/>
				<jsp:param name="value1" value="0원"/>
				<jsp:param name="sub1" value="주문 0건"/>
				<jsp:param name="label2" value="취소 · 환불"/>
				<jsp:param name="value2" value="0원"/>
				<jsp:param name="sub2" value="0건"/>
				<jsp:param name="label3" value="PG 수수료 (3.3%)"/>
				<jsp:param name="value3" value="0원"/>
				<jsp:param name="sub3" value="토스페이먼츠"/>
				<jsp:param name="label4" value="정산 금액"/>
				<jsp:param name="value4" value="0원"/>
				<jsp:param name="sub4" value="정산 예정 0원"/>
			</jsp:include>

			<!-- 목록 (체크박스 없음) -->
			<jsp:include page="../../layout/cards/admin/listCard.jsp">
				<jsp:param name="title" value="일자별 정산 내역"/>
				<jsp:param name="check" value="false"/>
				<jsp:param name="headers" value="정산일|주문 건수|결제 금액|취소 · 환불|PG 수수료|정산 금액|정산 상태"/>
				<jsp:param name="row1" value="날짜|값|값|값|값|값|badge:정산 예정"/>
				<jsp:param name="row2" value="날짜|값|값|값|값|값|badge:정산 예정"/>
				<jsp:param name="row3" value="날짜|값|값|값|값|값|badge:정산 완료"/>
				<jsp:param name="row4" value="날짜|값|값|값|값|값|badge:정산 완료"/>
				<jsp:param name="row5" value="날짜|값|값|값|값|값|badge:정산 완료"/>
				<jsp:param name="row6" value="날짜|값|값|값|값|값|badge:정산 완료"/>
				<jsp:param name="row7" value="날짜|값|값|값|값|값|badge:정산 완료"/>
				<jsp:param name="row8" value="날짜|값|값|값|값|값|badge:정산 완료"/>
				<jsp:param name="row9" value="날짜|값|값|값|값|값|badge:정산 완료"/>
				<jsp:param name="row10" value="날짜|값|값|값|값|값|badge:정산 완료"/>
																				
			</jsp:include>
		</main>
	</div>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>