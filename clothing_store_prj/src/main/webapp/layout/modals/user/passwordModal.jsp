<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals] 비밀번호 변경 (회원정보 수정)
  위치 : layout/modals/user/passwordModal.jsp
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/user/passwordModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#passwordModal">비밀번호 변경</button>
  ☆ 고정 모달 : DB 정보 안 들어감 (입력값만 보냄)
    보내는 값 : currentPassword, newPassword (newPasswordCheck 는 화면에서 일치 확인만)
--%>
<div class="modal fade" id="passwordModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered" style="max-width:440px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">비밀번호 변경</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<label class="form-label small fw-bold">현재 비밀번호</label>
				<input type="password" class="form-control mb-3" data-field="currentPassword" placeholder="현재 비밀번호를 입력해 주세요">
				<label class="form-label small fw-bold">새 비밀번호</label>
				<input type="password" class="form-control mb-1" data-field="newPassword" placeholder="영문/숫자/특수문자 조합 8~16자">
				<div class="small text-gray mb-3">영문 대소문자/숫자/특수문자 중 2가지 이상 조합, 8~16자</div>
				<label class="form-label small fw-bold">새 비밀번호 확인</label>
				<input type="password" class="form-control" data-field="newPasswordCheck" placeholder="새 비밀번호를 한 번 더 입력">
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-dark">변경</button>
			</div>
		</div>
	</div>
</div>
