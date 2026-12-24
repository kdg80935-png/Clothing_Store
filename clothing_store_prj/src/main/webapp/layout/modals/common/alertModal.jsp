<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals] 상태창 (확인 버튼 1개) : 사용자 · 관리자 공용
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/common/alertModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#alertModal">열기</button>
  바꿀 수 있는 값 (jsp:param)
    id     : 한 페이지에 상태창 여러 개면 다르게 (기본 alertModal) -> 버튼 data-bs-target="#그 id"
    title  : 타이틀      msg : 부제목      button : 버튼 글자 (기본 확인)
  예) <jsp:include page="../../layout/modals/common/alertModal.jsp"><jsp:param name="id" value="optionDone"/><jsp:param name="title" value="옵션이 변경되었습니다"/></jsp:include>
  ☆ 고정 모달 : DB 정보 안 들어감
--%>
<div class="modal fade" id="${empty param.id ? 'alertModal' : param.id}" tabindex="-1" aria-hidden="true">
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
				<button type="button" class="btn btn-dark" data-bs-dismiss="modal">${empty param.button ? '확인' : param.button}</button>
			</div>
		</div>
	</div>
</div>
