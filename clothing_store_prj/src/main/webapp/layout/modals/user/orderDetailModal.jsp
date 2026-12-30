<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals] 주문상세 (사용자) : 주문 / 상품 / 결제 / 배송 정보 보기만 (수정 없음)
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/user/orderDetailModal.jsp"></jsp:include>
  여는 버튼 : <a data-bs-toggle="modal" data-bs-target="#orderDetailModal">주문상세</a>
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    들어가는 정보 : orderNo, orderDate, status, orderItems(브랜드 · 상품명 · 사이즈 · 수량 · 금액), payMethod, totalPrice, receiver, phone, address, trackingNo
--%>
<div class="modal fade" id="orderDetailModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:600px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">주문 상세</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<table class="detail-table">
					<tr><th>주문번호</th><td data-field="orderNo">주문번호</td><th>주문일</th><td data-field="orderDate">날짜</td></tr>
					<tr><th>주문상태</th><td data-field="status" colspan="3">주문상태</td></tr>
				</table>

				<div class="sec-title">상품 정보</div>
				<!-- 주문 상품 : 상품 개수만큼 info-box 반복 -->
				<div data-field="orderItems">
					<div class="info-box">
						<div class="thumb" style="width:56px;height:56px"><img src="${pageContext.request.contextPath}/layout/common/images/no_image.svg" alt=""></div>
						<div class="flex-fill small">
							<div class="fw-bold">브랜드</div>
							<div>상품명</div>
							<div class="text-gray">사이즈 · 수량</div>
						</div>
					</div>
				</div>

				<div class="sec-title">결제 정보</div>
				<table class="detail-table">
					<tr><th>결제수단</th><td data-field="payMethod">결제수단</td><th>결제금액</th><td data-field="totalPrice">결제금액</td></tr>
				</table>

				<div class="sec-title">배송 정보</div>
				<table class="detail-table">
					<tr><th>받는 분</th><td data-field="receiver">받는 분</td><th>연락처</th><td data-field="phone">연락처</td></tr>
					<tr><th>주소</th><td data-field="address" colspan="3">주소</td></tr>
					<tr><th>송장번호</th><td data-field="trackingNo" colspan="3">송장번호</td></tr>
				</table>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-dark" data-bs-dismiss="modal">닫기</button>
			</div>
		</div>
	</div>
</div>
