<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals] 이용약관 (회원가입)
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/user/termsModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#termsModal">열기</button>
  바꿀 수 있는 값 (jsp:param)
    title (예 : [필수] 개인정보 수집 · 이용 동의)  내용은 파일 안 terms-box 글자 고치기
  ☆ 고정 모달 : DB 정보 안 들어감
--%>
<div class="modal fade" id="termsModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:480px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">${empty param.title ? '[필수] 이용약관 동의' : param.title}</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<div class="terms-box">
					<p class="fw-bold text-dark mb-1">제1조 (목적)</p>
					<p>이 약관은 회사가 제공하는 서비스의 이용 조건 및 절차, 회사와 회원의 권리·의무를 정하는 것을 목적으로 합니다.</p>
					<p class="fw-bold text-dark mb-1">제2조 (회원가입)</p>
					<p>회원가입은 이용자가 약관에 동의하고 가입 양식에 따라 회원정보를 입력하여 신청하며, 회사가 이를 승낙함으로써 성립합니다.</p>
					<p class="fw-bold text-dark mb-1">제3조 (주문 및 결제)</p>
					<p>회원은 회사가 정한 방법으로 상품을 주문하고 결제합니다.</p>
					<p class="fw-bold text-dark mb-1">제4조 (취소 및 반품)</p>
					<p>배송 준비 전에는 주문을 취소할 수 있으며, 배송 완료 후 7일 이내에 반품을 신청할 수 있습니다.</p>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-dark">동의합니다</button>
			</div>
		</div>
	</div>
</div>
