<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[사용자] 마이페이지 문의내역 : 헤더2 (위배너) + 바디 + 푸터"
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
<title>마이페이지 문의내역 | 입고</title>
<jsp:include page="../../layout/fragments/common/externalLink.jsp"></jsp:include>
<jsp:include page="../../layout/fragments/common/commonDesign.jsp"></jsp:include>

<style type="text/css">
body {
	font-family: "Inter", sans-serif
}
</style>

<!-- jQuery CDN -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
$(function(){
	// 뒤로가기 (‹ 마이페이지)
	$(".mypage-top .back").attr("href", "mypage.jsp");

	// 설계서처럼 첫 번째 문의는 펼친 상태로 시작
	$("#inquiry1").addClass("show");
	$("a[href='#inquiry1']").attr("aria-expanded", "true");

	// 문의 등록 -> 등록 완료
	openModal("#inquiryModal .modal-footer .btn-dark", "#inquiryDoneModal");
});//ready

// btn 을 누르면 modal 이 열리게 하기
function openModal(btn, modal){
	$(btn).attr({"data-bs-toggle":"modal", "data-bs-target":modal});
}//openModal

</script>
</head>

<body>
	<header>
		<jsp:include page="../../layout/fragments/user/naviBar.jsp"><jsp:param name="menu" value="마이페이지"/><jsp:param name="login" value="true"/></jsp:include>
	</header>
	<main>
		<div class="site-container site-body">
			<!-- 바디 : 마이페이지 문의내역 -->
			<div class="d-flex justify-content-between align-items-end">
				<jsp:include page="../../layout/fragments/user/mypageTop.jsp"><jsp:param name="title" value="문의내역"/></jsp:include>
				<button type="button" class="btn btn-dark px-4 mb-3" data-bs-toggle="modal" data-bs-target="#inquiryModal">문의하기</button>
			</div>

			<!-- 문의 목록 (제목 누르면 펼침) : no 는 1, 2, 3 ... 다르게 -->
			<jsp:include page="../../layout/fragments/user/inquiryItem.jsp"><jsp:param name="no" value="1"/><jsp:param name="secret" value="true"/></jsp:include>
			<jsp:include page="../../layout/fragments/user/inquiryItem.jsp"><jsp:param name="no" value="2"/><jsp:param name="status" value="답변대기"/></jsp:include>
			<jsp:include page="../../layout/fragments/user/inquiryItem.jsp"><jsp:param name="no" value="3"/></jsp:include>
			<jsp:include page="../../layout/fragments/user/inquiryItem.jsp"><jsp:param name="no" value="4"/></jsp:include>

			<!-- 페이지 번호 -->
			<jsp:include page="../../layout/fragments/common/pagination.jsp"></jsp:include>
		</div>
		<!-- FOOTER -->
		<footer class="site-container site-footer">
		<jsp:include page="../../layout/fragments/user/footer.jsp"></jsp:include>
		</footer>
	</main>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->
	<jsp:include page="../../layout/modals/user/inquiryModal.jsp"><jsp:param name="category" value="기타"/></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="inquiryDoneModal"/><jsp:param name="title" value="문의가 등록되었습니다."/><jsp:param name="msg" value="답변은 문의내역에서 볼 수 있어요."/></jsp:include>

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>
