<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  [modals] 리뷰 신고 : 신고 사유 + 상세 내용
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/user/reviewReportModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#reviewReportModal">열기</button>
  바꿀 수 있는 값 (jsp:param)
    reasons = 욕설 · 비방|광고 · 홍보|...   (신고 사유)
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    hidden input (data-field) = 누른 항목 번호 (저장할 때 같이 보냄)
    들어가는 정보 : reviewNo (신고할 리뷰 번호) / 보이는 칸은 사용자가 입력
--%>
<div class="modal fade" id="reviewReportModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:440px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">리뷰 신고</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="reviewNo">
				<label class="form-label small fw-bold">신고 사유</label>
				<c:forTokens var="r" items="${empty param.reasons ? '욕설 · 비방|광고 · 홍보|허위 사실|개인정보 노출|기타' : param.reasons}" delims="|" varStatus="vs">
				<div class="form-check"><input class="form-check-input" type="radio" name="reportType" id="rt${vs.index}" ${vs.first ? 'checked' : ''}><label class="form-check-label" for="rt${vs.index}">${r}</label></div>
				</c:forTokens>
				<textarea class="form-control mt-2" rows="4" placeholder="상세 사유를 입력해 주세요 (선택)"></textarea>
				<div class="small text-gray text-end mt-1">0 / 500</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-dark">신고하기</button>
			</div>
		</div>
	</div>
</div>
