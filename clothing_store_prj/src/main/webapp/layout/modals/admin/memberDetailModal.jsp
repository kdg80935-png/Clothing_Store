<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals/admin] 회원상세 : 기본 정보 / 활동 요약 + 회원 탈퇴 버튼
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/admin/memberDetailModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#memberDetailModal">열기</button>
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    이 화면 전용이라 항목 이름이나 칸을 바꾸려면 이 파일에서 바로 고치기
    들어가는 정보 : memberNo(숨김), memberId, name, email, phone, joinDate, address, orderCount, orderAmount, reviewCount, inquiryCount
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시
--%>
<div class="modal fade adm-modal " id="memberDetailModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:720px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">회원 상세</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="memberNo">
				<div class="sec-title mt-0">기본 정보</div>
				<table class="detail-table">
					<tr><th>아이디</th><td data-field="memberId" class="text-gray">아이디</td><th>이름</th><td data-field="name" class="text-gray">이름</td></tr>
					<tr><th>이메일</th><td data-field="email" class="text-gray">이메일</td><th>휴대폰</th><td data-field="phone" class="text-gray">휴대폰</td></tr>
					<tr><th>가입일</th><td data-field="joinDate" class="text-gray">가입일</td><th>기본 배송지</th><td data-field="address" class="text-gray">기본 배송지</td></tr>
				</table>
				<div class="sec-title">활동 요약</div>
				<table class="detail-table">
					<tr><th>총 주문</th><td data-field="orderCount" class="text-gray">총 주문</td><th>총 결제금액</th><td data-field="orderAmount" class="text-gray">총 결제금액</td></tr>
					<tr><th>리뷰 수</th><td data-field="reviewCount" class="text-gray">리뷰 수</td><th>문의 수</th><td data-field="inquiryCount" class="text-gray">문의 수</td></tr>
				</table>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line text-danger" data-bs-toggle="modal" data-bs-target="#memberWithdrawModal">회원 탈퇴</button>
				<button type="button" class="btn btn-dark" data-bs-dismiss="modal">닫기</button>
			</div>
		</div>
	</div>
</div>
