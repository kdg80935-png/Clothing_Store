<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[사용자] 마이페이지 : 헤더2 (위배너) + 바디 + 푸터"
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
<title>마이페이지 | 입고</title>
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
	// 설계서처럼 첫 번째 문의는 펼친 상태로 시작
	$("#inquiry1").addClass("show");
	$("a[href='#inquiry1']").attr("aria-expanded", "true");
});//ready

</script>
</head>

<body>
	<header>
		<jsp:include page="../../layout/fragments/user/naviBar.jsp"><jsp:param name="menu" value="마이페이지"/><jsp:param name="login" value="true"/></jsp:include>
	</header>
	<main>
		<div class="site-container site-body">
			<!-- 바디 : 마이페이지 -->
			<h2 class="fw-bold mt-4 mb-3">마이페이지</h2>
			<!-- 회원정보 -->
			<section class="mb-4">
				<div class="d-flex justify-content-between align-items-center mb-2">
					<h3 class="fs-4 fw-bold m-0">회원정보</h3>
				</div>
				<div class="history-card">
					<img class="rounded-circle border" src="${pageContext.request.contextPath}/layout/common/images/default_profile.svg" alt="" width="40" height="40">
					<div class="flex-fill fs-5 fw-bold"><span data-field="memberName">회원 이름</span> 님</div>
					<a class="btn btn-line btn-xs" href="${pageContext.request.contextPath}/pages/user/mypageProfile.jsp">회원정보 수정</a>
				</div>
			</section>

			<!-- 주문내역 : 상태별 개수 + 최근 주문 2건 -->
			<section class="mb-4">
				<div class="d-flex justify-content-between align-items-center mb-2">
					<h3 class="fs-4 fw-bold m-0">주문내역</h3>
					<a class="fs-10 text-gray text-decoration-underline" href="${pageContext.request.contextPath}/pages/user/mypageOrder.jsp" style="padding-right: 5px">더보기</a>
				</div>
				<div class="mb-3"><jsp:include page="../../layout/fragments/user/orderSummary.jsp"></jsp:include></div>
				<jsp:include page="../../layout/cards/user/orderCard.jsp"><jsp:param name="hideButtons" value="true"/></jsp:include>
				<jsp:include page="../../layout/cards/user/orderCard.jsp"><jsp:param name="hideButtons" value="true"/></jsp:include>
			</section>

			<!-- 리뷰내역 : 최근 리뷰 2건 -->
			<section class="mb-4">
				<div class="d-flex justify-content-between align-items-center mb-2">
					<h3 class="fs-4 fw-bold m-0">리뷰내역</h3>
					<a class="fs-10 text-gray text-decoration-underline" href="${pageContext.request.contextPath}/pages/user/mypageReview.jsp" style="padding-right: 5px">더보기</a>
				</div>
				<p class="text-gray mb-2">작성 가능한 리뷰 <span data-field="writableReviewCount">0</span>건</p>
				<jsp:include page="../../layout/cards/user/reviewHistoryCard.jsp"><jsp:param name="hideButtons" value="true"/></jsp:include>
				<jsp:include page="../../layout/cards/user/reviewHistoryCard.jsp"><jsp:param name="hideButtons" value="true"/></jsp:include>
			</section>

			<!-- 문의내역 : 최근 1:1 문의 2건 (제목 누르면 펼침) -->
			<section class="mb-4">
				<div class="d-flex justify-content-between align-items-center mb-2">
					<h3 class="fs-4 fw-bold m-0">문의내역</h3>
					<a class="fs-10 text-gray text-decoration-underline" href="${pageContext.request.contextPath}/pages/user/mypageInquiry.jsp" style="padding-right: 5px">더보기</a>
				</div>
				<jsp:include page="../../layout/fragments/user/inquiryItem.jsp"><jsp:param name="no" value="1"/></jsp:include>
				<jsp:include page="../../layout/fragments/user/inquiryItem.jsp"><jsp:param name="no" value="2"/><jsp:param name="status" value="답변대기"/></jsp:include>
			</section>
		</div>
		<!-- FOOTER -->
		<footer class="site-container site-footer">
		<jsp:include page="../../layout/fragments/user/footer.jsp"></jsp:include>
		</footer>
	</main>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>
