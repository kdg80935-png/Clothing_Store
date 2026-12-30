<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[사용자] 마이페이지 회원정보 수정 : 헤더2 (위배너) + 바디 + 푸터"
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
<title>마이페이지 회원정보 수정 | 입고</title>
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

	// 모달 안 버튼 -> 다음 모달 연결
	openModal("#passwordModal .modal-footer .btn-dark", "#passwordDoneModal");
	openModal("#withdrawModal .modal-footer .btn-dark", "#withdrawDoneModal");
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
			<!-- 바디 : 마이페이지 회원정보 수정 -->
			<jsp:include page="../../layout/fragments/user/mypageTop.jsp"><jsp:param name="title" value="회원정보 수정"/></jsp:include>

			<!-- 프로필 이미지 : 이미지 변경 = 파일 선택 창 -->
			<div class="d-flex align-items-center gap-3">
				<img class="rounded-circle border border-3" data-field="profileImage" src="${pageContext.request.contextPath}/layout/common/images/default_profile.svg" alt="" width="90" height="90">
				<div>
					<div class="fs-5 fw-bold mb-2"><span data-field="memberName">회원 이름</span> 님</div>
					<label class="btn btn-line btn-xs">이미지 변경<input type="file" class="d-none" accept="image/*"></label>
				</div>
			</div>
			<hr class="my-4">

			<!-- 로그인 정보 -->
			<h3 class="fs-4 fw-bold mb-3">로그인 정보</h3>
			<div class="row align-items-center mb-3">
				<div class="col-2 fs-6 fw-bold">아이디</div>
				<div class="col-5"><span class="fs-6" data-field="memberId">회원 아이디</span> <span class="small text-gray ms-2">변경 불가</span></div>
			</div>
			<div class="row align-items-center mb-3">
				<div class="col-2 fs-6 fw-bold">비밀번호</div>
				<div class="col-5"><button type="button" class="btn btn-line btn-sm px-3" data-bs-toggle="modal" data-bs-target="#passwordModal">비밀번호 변경</button></div>
			</div>
			<hr class="my-4">

			<!-- 개인 정보 -->
			<h3 class="fs-4 fw-bold mb-3">개인 정보 <span class="text-gray fw-normal ms-2" style="font-size:12px">바로 수정하고 아래 저장 버튼을 눌러 주세요.</span></h3>
			<div class="row align-items-center mb-3">
				<label class="col-2 fs-6 fw-bold" for="email">이메일 주소</label>
				<div class="col-5"><input type="email" class="form-control" id="email" data-field="email" placeholder="이메일 주소"></div>
			</div>
			<div class="row align-items-center mb-3">
				<label class="col-2 fs-6 fw-bold" for="memberName">이름</label>
				<div class="col-5"><input type="text" class="form-control" id="memberName" data-field="memberName" placeholder="이름"></div>
			</div>
			<div class="row align-items-center mb-3">
				<label class="col-2 fs-6 fw-bold" for="phone">휴대폰 번호</label>
				<div class="col-5"><input type="tel" class="form-control" id="phone" data-field="phone" placeholder="휴대폰 번호"></div>
			</div>
			<hr class="my-4">

			<!-- 배송지 정보 -->
			<h3 class="fs-4 fw-bold mb-3">배송지 정보</h3>
			<div class="row align-items-center mb-3">
				<div class="col-2 fs-6 fw-bold">배송지</div>
				<div class="col-5">
					<div class="fs-6">(<span data-field="zipcode">우편번호</span>) <span data-field="address">주소</span></div>
					<div class="fs-6 text-gray" data-field="addressDetail">상세주소</div>
				</div>
				<div class="col-2"><button type="button" class="btn btn-line btn-sm px-3">배송지 변경</button></div>
			</div>

			<!-- 취소 / 저장 -->
			<div class="d-flex justify-content-center gap-3 my-5">
				<a class="btn btn-line py-3" style="width:160px" href="${pageContext.request.contextPath}/pages/user/mypage.jsp">취소</a>
				<button type="button" class="btn btn-dark py-3" style="width:160px" data-bs-toggle="modal" data-bs-target="#saveDoneModal">저장</button>
			</div>

			<!-- 회원 탈퇴 -->
			<p class="mb-5"><a href="javascript:void(0)" class="small text-gray" data-bs-toggle="modal" data-bs-target="#withdrawModal">회원 탈퇴</a></p>
		</div>
		<!-- FOOTER -->
		<footer class="site-container site-footer">
		<jsp:include page="../../layout/fragments/user/footer.jsp"></jsp:include>
		</footer>
	</main>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->
	<jsp:include page="../../layout/modals/user/passwordModal.jsp"></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="passwordDoneModal"/><jsp:param name="title" value="비밀번호가 변경되었습니다."/><jsp:param name="msg" value="다음 로그인부터 새 비밀번호를 사용해 주세요."/></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="saveDoneModal"/><jsp:param name="title" value="저장되었습니다."/><jsp:param name="msg" value="변경한 내용이 저장되었어요."/></jsp:include>
	<jsp:include page="../../layout/modals/common/confirmModal.jsp"><jsp:param name="id" value="withdrawModal"/><jsp:param name="title" value="정말 탈퇴하시겠습니까?"/><jsp:param name="msg" value="탈퇴하면 회원 정보가 삭제되고 되돌릴 수 없어요."/><jsp:param name="okText" value="탈퇴"/></jsp:include>
	<jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="withdrawDoneModal"/><jsp:param name="title" value="회원 탈퇴가 완료되었습니다."/><jsp:param name="msg" value="그동안 이용해 주셔서 감사합니다."/></jsp:include>

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>