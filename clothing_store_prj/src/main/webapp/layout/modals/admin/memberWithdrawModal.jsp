<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals/admin] 회원탈퇴 : 탈퇴 사유 + 상세 사유
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/admin/memberWithdrawModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#memberWithdrawModal">열기</button>
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    이 화면 전용이라 항목 이름이나 칸을 바꾸려면 이 파일에서 바로 고치기
    들어가는 정보 : memberNo, memberId
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시 → param 이나 DB 값이 들어오면 실제 값
--%>
<div class="modal fade" id="memberWithdrawModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:460px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">회원 탈퇴</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="memberNo">
				<p class="mb-2"><b data-field="memberId">아이디</b> 회원을 탈퇴 처리합니다.</p>
				<label class="form-label small fw-bold">탈퇴 사유</label>
				<select class="form-select mb-2"><option>운영 정책 위반</option><option>부정 거래</option><option>장기 미사용</option><option>회원 요청</option><option>기타</option></select>
				<textarea class="form-control mb-2" rows="3" placeholder="상세 사유 (선택)"></textarea>
				<div class="gray-box text-danger">탈퇴 처리하면 로그인할 수 없고 되돌릴 수 없습니다.</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-dark">탈퇴 처리</button>
			</div>
		</div>
	</div>
</div>
