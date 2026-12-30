<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[관리자] 신고 관리 : 사이드메뉴(신고 관리) + 바디"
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
<title>신고 관리 | 입고 관리자</title>
<jsp:include page="../../layout/fragments/common/externalLink.jsp"></jsp:include>
<jsp:include page="../../layout/fragments/common/commonDesign.jsp"></jsp:include>

<style type="text/css">
/* 현황 박스 색 (설계서) : 처리 대기만 빨강 */
.summary-boxes > div {
	background: #eef2f6;
	border: 0
}

.summary-boxes > div:nth-child(2) {
	background: #f8ecec
}
</style>

<!-- jQuery CDN -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
$(function(){
	// 목록 [처리] -> 신고 처리 -> [처리 완료] -> 완료
	openModal(".adm-table button", "#reportProcessModal");
	openModal("#reportProcessModal .modal-footer .btn-dark", "#processDoneModal");
});//ready

// btn 을 누르면 modal 이 열리게 하기
function openModal(btn, modal){
	$(btn).attr({"data-bs-toggle":"modal", "data-bs-target":modal});
}//openModal

</script>
</head>

<body>
	<div class="admin-layout">
		<jsp:include page="../../layout/fragments/admin/sideBar.jsp"><jsp:param name="menu" value="신고 관리"/></jsp:include>
		<main class="admin-body">
			<!-- 바디 : 신고 관리 -->
			<h2 class="fw-bold mb-3">신고 관리</h2>

			<!-- 현황 -->
			<div class="adm-card pb-1">
				<jsp:include page="../../layout/cards/admin/summaryBoxes.jsp">
					<jsp:param name="label1" value="전체 신고"/>
					<jsp:param name="value1" value="0"/>
					<jsp:param name="label2" value="처리 대기"/>
					<jsp:param name="value2" value="0"/>
					<jsp:param name="label3" value="처리 완료"/>
					<jsp:param name="value3" value="0"/>
					<jsp:param name="label4" value="반려"/>
					<jsp:param name="value4" value="0"/>
				</jsp:include>
			</div>

			<!-- 검색 -->
			<jsp:include page="../../layout/cards/admin/searchCard.jsp">
				<jsp:param name="periodLabel" value="신고일"/>
				<jsp:param name="radio1Label" value="처리 상태"/>
				<jsp:param name="radio1Items" value="전체|접수|처리완료|반려"/>
				<jsp:param name="radio2Label" value="신고 유형"/>
				<jsp:param name="radio2Items" value="전체|욕설 · 비방|광고 · 홍보|허위 리뷰|기타"/>
				<jsp:param name="keywordItems" value="상품명|리뷰 작성자|신고자"/>
			</jsp:include>

			<!-- 목록 -->
			<jsp:include page="../../layout/cards/admin/listCard.jsp">
				<jsp:param name="title" value="신고 목록"/>
				<jsp:param name="headers" value="신고일|신고 유형|대상 리뷰|리뷰 작성자|신고자|누적 신고|처리 상태|관리"/>
				<jsp:param name="row1" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row2" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row3" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row4" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row5" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row6" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row7" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row8" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row9" value="값|값|값|값|값|값|badge:값|btn:처리"/>
				<jsp:param name="row10" value="값|값|값|값|값|값|badge:값|btn:처리"/>
			</jsp:include>
		</main>
	</div>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->
	<jsp:include page="../../layout/modals/admin/reportProcessModal.jsp"></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="processDoneModal"/><jsp:param name="title" value="처리되었습니다."/><jsp:param name="msg" value="신고 처리 결과가 저장되었어요."/></jsp:include>

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>