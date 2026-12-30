<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[사용자] 마이페이지 리뷰내역 : 헤더2 (위배너) + 바디 + 푸터"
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
<title>마이페이지 리뷰내역 | 입고</title>
<jsp:include page="../../layout/fragments/common/externalLink.jsp"></jsp:include>
<jsp:include page="../../layout/fragments/common/commonDesign.jsp"></jsp:include>

<style type="text/css">
body {
	font-family: "Malgun Gothic", sans-serif
}
</style>

<!-- jQuery CDN -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
$(function(){
	// 뒤로가기 (‹ 마이페이지)
	$(".mypage-top .back").attr("href", "mypage.jsp");

	// 리뷰 모달은 하나라서 누른 버튼에 따라 글자와 다음 모달을 바꿈
	$(".history-card button:contains('수정')").click(function(){
		setReviewModal("리뷰 수정", "수정 완료", "#editDoneModal");
	});//click
	$(".order-card button:contains('리뷰 쓰기')").click(function(){
		setReviewModal("리뷰 작성", "등록", "#reviewDoneModal");
	});//click

	// 삭제 확인창 -> 삭제 완료
	openModal("#confirmModal .modal-footer .btn-dark", "#deleteDoneModal");
});//ready

// btn 을 누르면 modal 이 열리게 하기
function openModal(btn, modal){
	$(btn).attr({"data-bs-toggle":"modal", "data-bs-target":modal});
}//openModal

// 리뷰 모달 제목, 버튼 글자, 버튼 누르면 열릴 모달 정하기
function setReviewModal(title, btnText, nextModal){
	$("#reviewWriteModal .modal-title").text(title);
	$("#reviewWriteModal .modal-footer .btn-dark").text(btnText);
	openModal("#reviewWriteModal .modal-footer .btn-dark", nextModal);
}//setReviewModal

</script>
</head>

<body>
	<header>
		<jsp:include page="../../layout/fragments/user/naviBar.jsp"><jsp:param name="menu" value="마이페이지"/><jsp:param name="login" value="true"/></jsp:include>
	</header>
	<main>
		<div class="site-container site-body">
			<!-- 바디 : 마이페이지 리뷰내역 -->
			<jsp:include page="../../layout/fragments/user/mypageTop.jsp"><jsp:param name="title" value="리뷰내역"/></jsp:include>

			<!-- 리뷰 혜택 안내 -->
			<div class="gray-box mb-3">
				<div class="fs-6 fw-bold">리뷰 쓰고 할인 혜택 받으세요!</div>
				<div class="small text-gray">구매확정한 상품에 리뷰를 남기면 다음 구매 시 할인 혜택을 드려요.</div>
			</div>

			<!-- 탭 -->
			<ul class="nav home-tabs mb-3">
				<li class="nav-item"><button type="button" class="nav-link active" data-bs-toggle="tab" data-bs-target="#writtenTab">작성한 리뷰</button></li>
				<li class="nav-item"><button type="button" class="nav-link" data-bs-toggle="tab" data-bs-target="#writableTab">작성 가능한 리뷰 (<span data-field="writableReviewCount">0</span>)</button></li>
			</ul>

			<div class="tab-content">
				<!-- 작성한 리뷰 -->
				<div class="tab-pane show active" id="writtenTab">
					<p class="text-gray mb-2">작성한 리뷰 <span data-field="totalCount">0</span>개</p>
					<jsp:include page="../../layout/cards/user/reviewHistoryCard.jsp"></jsp:include>
					<jsp:include page="../../layout/cards/user/reviewHistoryCard.jsp"></jsp:include>
					<jsp:include page="../../layout/cards/user/reviewHistoryCard.jsp"></jsp:include>
					<jsp:include page="../../layout/cards/user/reviewHistoryCard.jsp"></jsp:include>
				</div>
				<!-- 작성 가능한 리뷰 : 구매확정한 주문 -->
				<div class="tab-pane" id="writableTab">
					<p class="text-gray mb-2">작성 가능한 리뷰 <span data-field="writableReviewCount">0</span>개</p>
					<jsp:include page="../../layout/cards/user/orderCard.jsp"><jsp:param name="status" value="구매확정"/></jsp:include>
					<jsp:include page="../../layout/cards/user/orderCard.jsp"><jsp:param name="status" value="구매확정"/></jsp:include>
				</div>
			</div>

			<!-- 페이지 번호 -->
			<jsp:include page="../../layout/fragments/common/pagination.jsp"></jsp:include>
		</div>
		<!-- FOOTER -->
		<footer class="site-container site-footer">
		<jsp:include page="../../layout/fragments/user/footer.jsp"></jsp:include>
		</footer>
	</main>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->
	<jsp:include page="../../layout/modals/user/reviewWriteModal.jsp"></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="editDoneModal"/><jsp:param name="title" value="수정되었습니다."/><jsp:param name="msg" value="변경한 내용이 저장되었어요."/></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="reviewDoneModal"/><jsp:param name="title" value="리뷰가 등록되었습니다."/><jsp:param name="msg" value="작성한 리뷰는 리뷰내역에서 볼 수 있어요."/></jsp:include>
	<jsp:include page="../../layout/modals/common/confirmModal.jsp"><jsp:param name="title" value="리뷰를 삭제하시겠습니까?"/><jsp:param name="msg" value="삭제한 리뷰는 되돌릴 수 없어요."/><jsp:param name="okText" value="삭제"/></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="deleteDoneModal"/><jsp:param name="title" value="리뷰가 삭제되었습니다."/><jsp:param name="msg" value="작성하신 리뷰가 삭제되었어요."/></jsp:include>

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>