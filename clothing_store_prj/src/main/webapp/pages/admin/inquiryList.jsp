<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[관리자] 문의 조회 : 사이드메뉴(문의 조회) + 바디"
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
<title>문의 조회 | 입고 관리자</title>
<jsp:include page="../../layout/fragments/common/externalLink.jsp"></jsp:include>
<jsp:include page="../../layout/fragments/common/commonDesign.jsp"></jsp:include>

<style type="text/css">

</style>

<!-- jQuery CDN -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
$(function(){
	// 목록 [상세] -> 문의 상세
	openModal(".adm-table button", "#inquiryDetailModal");
	$(".adm-table button").click(function(){
		var row=$(this).closest("tr").text();
		setInquiryModal(row.includes("답변완료"), row.includes("기타 문의"));
	});//click

	// [답변 등록] [수정 저장] -> 완료 / [문의 삭제] -> 확인창 -> 완료
	openModal("#inquiryDetailModal .modal-footer .btn-dark", "#saveDoneModal");
	openModal("#inquiryDetailModal .btn-red-line", "#confirmModal");
	openModal("#confirmModal .modal-footer .btn-dark", "#deleteDoneModal");
});//ready

// btn 을 누르면 modal 이 열리게 하기
function openModal(btn, modal){
	$(btn).attr({"data-bs-toggle":"modal", "data-bs-target":modal});
}//openModal

// 문의 상세 모양 바꾸기 : answered = 답변 있음, etc = 기타 문의 (상품 칸 숨김)
function setInquiryModal(answered, etc){
	var modal=$("#inquiryDetailModal");
	modal.find(".info-box").toggleClass("d-none", etc);
	modal.find("[data-field='status']").text(answered ? "답변완료" : "답변대기");

	// 답변 있을 때만 보이는 것
	modal.find("span:contains('답변 수정'), span:contains('최초 답변'), button:contains('수정 저장')").toggleClass("d-none", !answered);
	// 답변 없을 때만 보이는 것
	modal.find("span:contains('답변 등록'), button:contains('답변 등록')").toggleClass("d-none", answered);
}//setInquiryModal

</script>
</head>

<body>
	<div class="admin-layout">
		<jsp:include page="../../layout/fragments/admin/sideBar.jsp"><jsp:param name="menu" value="문의 조회"/></jsp:include>
		<main class="admin-body">
			<!-- 바디 : 문의 조회 -->
			<h2 class="fw-bold mb-3">문의 관리</h2>

			<!-- 검색 -->
			<jsp:include page="../../layout/cards/admin/searchCard.jsp">
				<jsp:param name="periodLabel" value="작성일"/>
				<jsp:param name="radio1Label" value="문의 카테고리"/>
				<jsp:param name="radio1Items" value="전체|상품 문의|기타 문의"/>
				<jsp:param name="radio2Label" value="답변 상태"/>
				<jsp:param name="radio2Items" value="전체|답변대기|답변완료"/>
				<jsp:param name="keywordItems" value="문의 제목|작성자|상품명"/>
			</jsp:include>

			<!-- 목록 : - 는 빈 칸 (기타 문의는 상품 없음) -->
			<jsp:include page="../../layout/cards/admin/listCard.jsp">
				<jsp:param name="title" value="문의 목록"/>
				<jsp:param name="headers" value="카테고리|문의 유형|상품명|작성자|문의 제목|비밀글|작성일|답변 상태|관리"/>
				<jsp:param name="row1" value="값|값|값|값|값|값|값|badge:답변대기|btn:상세"/>
				<jsp:param name="row2" value="값|값|값|값|값|값|값|badge:답변완료|btn:상세"/>
				<jsp:param name="row3" value="값|값|값|값|값|값|값|badge:답변완료|btn:상세"/>
				<jsp:param name="row4" value="값|값|값|값|값|값|값|badge:답변완료|btn:상세"/>
				<jsp:param name="row5" value="값|값|값|값|값|값|값|badge:답변완료|btn:상세"/>
				<jsp:param name="row6" value="값|값|값|값|값|값|값|badge:답변대기|btn:상세"/>
				<jsp:param name="row7" value="값|값|값|값|값|값|값|badge:답변완료|btn:상세"/>
				<jsp:param name="row8" value="값|값|값|값|값|값|값|badge:답변완료|btn:상세"/>
				<jsp:param name="row9" value="값|값|값|값|값|값|값|badge:답변완료|btn:상세"/>
				<jsp:param name="row10" value="값|값|값|값|값|값|값|badge:답변완료|btn:상세"/>
			</jsp:include>
		</main>
	</div>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->
	<jsp:include page="../../layout/modals/admin/inquiryDetailModal.jsp"></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="saveDoneModal"/><jsp:param name="title" value="저장되었습니다."/><jsp:param name="msg" value="답변이 저장되었어요."/></jsp:include>
	<jsp:include page="../../layout/modals/common/confirmModal.jsp"><jsp:param name="title" value="문의를 삭제하시겠습니까?"/><jsp:param name="msg" value="삭제한 문의는 되돌릴 수 없어요."/><jsp:param name="okText" value="삭제"/></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="deleteDoneModal"/><jsp:param name="title" value="삭제되었습니다."/><jsp:param name="msg" value="문의가 삭제되었어요."/></jsp:include>

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>
