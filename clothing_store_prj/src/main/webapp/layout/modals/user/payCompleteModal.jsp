<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals] 결제 완료 + 리뷰 혜택 안내
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/user/payCompleteModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#payCompleteModal">열기</button>
  바꿀 수 있는 값 (jsp:param)
    title / msg
  ☆ 고정 모달 : DB 정보 안 들어감
--%>
<div class="modal fade" id="payCompleteModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:420px">
		<div class="modal-content">
			<div class="modal-header pb-0">
				<button type="button" class="btn-close ms-auto" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<div class="modal-msg">
					<h5>${empty param.title ? '결제가 완료되었습니다.' : param.title}</h5>
					<p>${empty param.msg ? '주문 내역은 마이페이지에서 확인할 수 있어요.' : param.msg}</p>
				</div>
				<div class="gray-box text-center mt-3">
					<div class="fw-bold mb-1">리뷰 쓰면 할인 혜택을 드려요!</div>
					<div class="text-gray small">구매확정 후 리뷰를 작성하면 다음 구매 때 쓸 수 있는 혜택을 받아요.</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line">쇼핑 계속하기</button>
				<button type="button" class="btn btn-dark">마이페이지로</button>
			</div>
		</div>
	</div>
</div>
