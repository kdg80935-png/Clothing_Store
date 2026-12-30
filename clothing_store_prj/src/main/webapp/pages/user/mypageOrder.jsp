<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[사용자] 마이페이지 주문내역 : 헤더2 (위배너) + 바디 + 푸터"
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
<title>마이페이지 주문내역 | 입고</title>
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
	
	// 버튼 -> 모달 연결
	openModal(".order-card button:contains('주문 취소')", "#cancelDoneModal");
	openModal(".order-card button:contains('반품 신청')", "#returnDoneModal");
	openModal(".order-card button:contains('구매확정')", "#buyConfirmModal");
	openModal(".order-card button:contains('배송 조회')", "#orderDetailModal");
	
	// 주문상세 -> 모달
	openModal(".order-card .head a", "#orderDetailModal");
	
	// 모달 안 버튼 -> 다음 모달 연결
	openModal("#buyConfirmModal .modal-footer .btn-dark", "#buyDoneModal");
	openModal("#reviewWriteModal .modal-footer .btn-dark", "#reviewDoneModal");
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
			<!-- 바디 : 마이페이지 주문내역 -->
			<jsp:include page="../../layout/fragments/user/mypageTop.jsp"><jsp:param name="title" value="주문내역"/></jsp:include>

			<!-- 주문 상태 요약 -->
			<div class="mb-3"><jsp:include page="../../layout/fragments/user/orderSummary.jsp"></jsp:include></div>

			<!-- 기간 조회 -->
			<div class="d-flex align-items-center gap-2 mb-3">
				<input type="radio" class="btn-check" name="period" id="period1" value="1주일"><label class="period-btn" for="period1">1주일</label>
				<input type="radio" class="btn-check" name="period" id="period2" value="1개월" checked><label class="period-btn" for="period2">1개월</label>
				<input type="radio" class="btn-check" name="period" id="period3" value="3개월"><label class="period-btn" for="period3">3개월</label>
				<input type="radio" class="btn-check" name="period" id="period4" value="6개월"><label class="period-btn" for="period4">6개월</label>
				<input type="text" placeholder="시작일" onfocus="this.type='date'" onblur="if(!this.value)this.type='text'" class="form-control form-control-sm ms-3" style="width:140px"> ~
				<input type="text" placeholder="종료일" onfocus="this.type='date'" onblur="if(!this.value)this.type='text'" class="form-control form-control-sm" style="width:140px">
				<button type="button" class="btn btn-dark btn-sm px-3">조회</button>
			</div>

			<!-- 주문 목록 : 상태마다 버튼이 다름 -->
			<jsp:include page="../../layout/cards/user/orderCard.jsp"><jsp:param name="status" value="배송준비중"/></jsp:include>
			<jsp:include page="../../layout/cards/user/orderCard.jsp"><jsp:param name="status" value="배송중"/></jsp:include>
			<jsp:include page="../../layout/cards/user/orderCard.jsp"><jsp:param name="status" value="배송완료"/></jsp:include>
			<jsp:include page="../../layout/cards/user/orderCard.jsp"><jsp:param name="status" value="구매확정"/></jsp:include>
			<p class="small text-gray">주문 취소는 배송 준비중일 때만 가능해요.</p>

			<!-- 페이지 번호 -->
			<jsp:include page="../../layout/fragments/common/pagination.jsp"></jsp:include>
		</div>
		<!-- FOOTER -->
		<footer class="site-container site-footer">
		<jsp:include page="../../layout/fragments/user/footer.jsp"></jsp:include>
		</footer>
	</main>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="cancelDoneModal"/><jsp:param name="title" value="주문이 취소되었습니다."/><jsp:param name="msg" value="결제하신 수단으로 환불이 진행돼요."/></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="returnDoneModal"/><jsp:param name="title" value="반품 신청이 완료되었습니다."/><jsp:param name="msg" value="회수 후 택배비를 차감한 금액을 환불해 드려요."/></jsp:include>
	<jsp:include page="../../layout/modals/common/confirmModal.jsp"><jsp:param name="id" value="buyConfirmModal"/><jsp:param name="title" value="구매를 확정하시겠습니까?"/><jsp:param name="msg" value="구매확정 후에는 반품 신청을 할 수 없어요."/><jsp:param name="okText" value="구매확정"/></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="buyDoneModal"/><jsp:param name="title" value="구매가 확정되었습니다."/><jsp:param name="msg" value="이용해 주셔서 감사합니다."/></jsp:include>
	<jsp:include page="../../layout/modals/user/reviewWriteModal.jsp"></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="reviewDoneModal"/><jsp:param name="title" value="리뷰가 등록되었습니다."/><jsp:param name="msg" value="작성한 리뷰는 리뷰내역에서 볼 수 있어요."/></jsp:include>
	<jsp:include page="../../layout/modals/user/orderDetailModal.jsp"></jsp:include>
	
	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>