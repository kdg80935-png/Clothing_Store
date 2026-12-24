<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals/admin] 주문상세 : 상품 / 결제 / 배송 정보 + 주문 상태 · 배송 상태 · 송장 저장 + 취소 요청 처리
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/admin/orderDetailModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#orderDetailModal">열기</button>
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    이 화면 전용이라 항목 이름이나 칸을 바꾸려면 이 파일에서 바로 고치기
    들어가는 정보 : orderNo, orderItems(브랜드 · 상품명 · 사이즈 · 수량 · 금액), payMethod, totalPrice, paidDate, pgTid, receiver, address, orderStatus, deliveryStatus, trackingNo, cancelRequest(cancelType, requestDate, reason, refundMethod, refundAmount), adminMemo
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시
  상태 값(option) 은 DB 코드 정해지면 맞추기
  취소 요청 칸 : 취소 · 반품 요청이 있을 때만 보이기 (숨기기 방식)
--%>
<div class="modal fade adm-modal ui-modal" id="orderDetailModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:640px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">주문 상세 · <span data-field="orderNo" class="text-gray">주문번호</span></h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<div class="sec-title mt-0">상품 정보</div>
				<!-- 주문 상품 : 상품 개수만큼 info-box 반복 -->
				<div data-field="orderItems">
				<div class="info-box">
					<div class="thumb" style="width:56px;height:56px"><img src="${pageContext.request.contextPath}/layout/common/images/no_image.svg" alt=""></div>
					<div class="flex-fill small">
						<div class="fw-bold">브랜드</div>
						<div class="text-gray">상품명</div>
						<div class="text-gray">사이즈 · 수량</div>
					</div>
					<div class="fw-bold text-gray">금액</div>
				</div>
				</div>

				<div class="sec-title">결제 정보</div>
				<table class="detail-table">
					<tr><th>결제수단</th><td data-field="payMethod" class="text-gray">결제수단</td><th>결제금액</th><td data-field="totalPrice" class="text-gray">결제금액</td></tr>
					<tr><th>결제일시</th><td data-field="paidDate" class="text-gray">결제일시</td><th>PG 승인번호</th><td data-field="pgTid" class="text-gray">PG 승인번호</td></tr>
				</table>

				<div class="sec-title">배송 정보</div>
				<table class="detail-table mb-2">
					<tr><th>받는 분</th><td data-field="receiver" class="text-gray">받는 분 · 연락처</td><th>주소</th><td data-field="address" class="text-gray">주소</td></tr>
				</table>
				<div class="d-flex align-items-center gap-2 small mb-2">
					<span class="fw-bold" style="width:56px">주문 상태</span>
					<select class="form-select form-select-sm" style="width:150px" data-field="orderStatus"><option>결제완료</option><option>취소요청</option><option>취소완료</option><option>반품요청</option><option>반품완료</option><option>구매확정</option></select>
					<span class="fw-bold ms-2">배송 상태</span>
					<select class="form-select form-select-sm" style="width:150px" data-field="deliveryStatus"><option>배송준비중</option><option>배송중</option><option>배송완료</option></select>
				</div>
				<div class="d-flex align-items-center gap-2 small">
					<span class="fw-bold" style="width:56px">송장번호</span>
					<input type="text" class="form-control form-control-sm" style="width:170px" placeholder="송장번호 입력" data-field="trackingNo">
					<button type="button" class="btn btn-dark btn-xs ms-auto">저장</button>
				</div>

				<!-- 취소 · 반품 요청 : 요청이 있을 때만 보이기 (없으면 이 div 에 d-none) -->
				<div data-field="cancelRequest">
					<div class="sec-title">취소 요청 <span class="badge-red" data-field="cancelType">취소 요청</span></div>
					<table class="detail-table">
						<tr><th>요청일시</th><td data-field="requestDate" class="text-gray">요청일시</td><th>취소 사유</th><td data-field="reason" class="text-gray">취소 사유</td></tr>
						<tr><th>환불 수단</th><td data-field="refundMethod" class="text-gray">환불 수단</td><th>환불 예정 금액</th><td data-field="refundAmount" class="text-gray">환불 예정 금액</td></tr>
					</table>
					<textarea class="form-control form-control-sm" rows="3" placeholder="관리자 메모를 입력하세요" data-field="adminMemo"></textarea>
					<div class="d-flex justify-content-end gap-2 mt-2">
						<button type="button" class="btn btn-line btn-xs">취소 거절</button>
						<button type="button" class="btn btn-dark btn-xs">취소 승인</button>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-red-line">주문 삭제</button>
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">닫기</button>
			</div>
		</div>
	</div>
</div>
