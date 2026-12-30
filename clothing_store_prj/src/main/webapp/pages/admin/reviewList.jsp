<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[관리자] 리뷰 조회 : 사이드메뉴(리뷰 조회) + 바디"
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
<title>리뷰 조회 | 입고 관리자</title>
<jsp:include page="../../layout/fragments/common/externalLink.jsp"></jsp:include>
<jsp:include page="../../layout/fragments/common/commonDesign.jsp"></jsp:include>

<style type="text/css">

</style>

<!-- jQuery CDN -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
$(function(){
	// 목록 [상세] -> 리뷰 상세 -> [저장] -> 완료
	openModal(".adm-table button", "#reviewDetailModal");
	openModal("#reviewDetailModal .modal-footer .btn-dark", "#saveDoneModal");
});//ready

// btn 을 누르면 modal 이 열리게 하기
function openModal(btn, modal){
	$(btn).attr({"data-bs-toggle":"modal", "data-bs-target":modal});
}//openModal

</script>
</head>

<body>
	<div class="admin-layout">
		<jsp:include page="../../layout/fragments/admin/sideBar.jsp"><jsp:param name="menu" value="리뷰 조회"/></jsp:include>
		<main class="admin-body">
			<!-- 바디 : 리뷰 조회 -->
			<h2 class="fw-bold mb-3">리뷰 관리</h2>

			<!-- 검색 -->
			<jsp:include page="../../layout/cards/admin/searchCard.jsp">
				<jsp:param name="periodLabel" value="작성일"/>
				<jsp:param name="radio1Label" value="평점"/>
				<jsp:param name="radio1Items" value="전체|5점|4점|3점|2점|1점"/>
				<jsp:param name="radio2Label" value="신고 여부"/>
				<jsp:param name="radio2Items" value="전체|있음|없음"/>
				<jsp:param name="keywordItems" value="상품명|작성자|리뷰 내용"/>
			</jsp:include>

			<!-- 목록 -->
			<jsp:include page="../../layout/cards/admin/listCard.jsp">
				<jsp:param name="title" value="리뷰 목록"/>
				<jsp:param name="headers" value="상품명|작성자|평점|리뷰 내용|신고|작성일|관리"/>
				<jsp:param name="row1" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row2" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row3" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row4" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row5" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row6" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row7" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row8" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row9" value="값|값|값|값|값|값|btn:상세"/>
				<jsp:param name="row10" value="값|값|값|값|값|값|btn:상세"/>
			</jsp:include>
		</main>
	</div>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->
	<jsp:include page="../../layout/modals/admin/reviewDetailModal.jsp"></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="saveDoneModal"/><jsp:param name="title" value="저장되었습니다."/><jsp:param name="msg" value="변경한 내용이 저장되었어요."/></jsp:include>

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>
