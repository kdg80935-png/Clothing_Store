<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals] 확인창 (취소 / 확인) : 사용자 · 관리자 공용
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/common/confirmModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#confirmModal">열기</button>
  바꿀 수 있는 값 (jsp:param)
    id : 여러 개면 다르게 (기본 confirmModal)    title / msg / okText (기본 확인) / cancelText (기본 취소)
  예) 삭제 확인 : <jsp:param name="title" value="삭제할까요?"/><jsp:param name="okText" value="삭제"/>
  ☆ 고정 모달 : DB 정보 안 들어감
--%>
<div class="modal fade" id="${empty param.id ? 'confirmModal' : param.id}" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:380px">
		<div class="modal-content">
			<div class="modal-header pb-0">
				<button type="button" class="btn-close ms-auto" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<div class="modal-msg">
					<h5>${empty param.title ? '타이틀' : param.title}</h5>
					<p>${empty param.msg ? '부제목' : param.msg}</p>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">${empty param.cancelText ? '취소' : param.cancelText}</button>
				<button type="button" class="btn btn-dark">${empty param.okText ? '확인' : param.okText}</button>
			</div>
		</div>
	</div>
</div>
