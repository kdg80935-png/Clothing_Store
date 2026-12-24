<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals/admin] 신고처리 : 신고 정보 / 신고 사유 / 대상 리뷰 / 처리 방법 · 메모 · 알림
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/admin/reportProcessModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#reportProcessModal">열기</button>
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    이 화면 전용이라 항목 이름이나 칸을 바꾸려면 이 파일에서 바로 고치기
    들어가는 정보 : reportNo(숨김), reportDate, reporterId, reportType, reportCount, reason, productImage, writerId, rating, reviewDate, reviewContent, adminMemo
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시
--%>
<div class="modal fade adm-modal ui-modal" id="reportProcessModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:560px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">신고 처리</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="reportNo">
				<div class="sec-title mt-0">신고 정보</div>
				<table class="detail-table mb-2">
					<tr><th>신고일</th><td data-field="reportDate" class="text-gray">신고일</td><th>신고자</th><td data-field="reporterId" class="text-gray">신고자</td></tr>
					<tr><th>신고 유형</th><td data-field="reportType" class="text-gray">신고 유형</td><th>누적 신고</th><td data-field="reportCount" class="text-gray">누적 신고</td></tr>
				</table>
				<div class="text-box text-gray" data-field="reason">신고 사유</div>

				<div class="sec-title">대상 리뷰</div>
				<div class="gray-box d-flex gap-3">
					<div class="thumb" style="width:48px;height:48px"><img src="${pageContext.request.contextPath}/layout/common/images/no_image.svg" alt="" data-field="productImage"></div>
					<div class="small">
						<div class="fw-bold"><span data-field="writerId">작성자</span> · <span data-field="rating">평점</span> · <span data-field="reviewDate">작성일</span></div>
						<div class="text-gray" data-field="reviewContent">리뷰 내용</div>
					</div>
				</div>

				<div class="sec-title">처리 방법</div>
				<div class="d-flex justify-content-between mb-2" style="max-width:520px">
					<div class="form-check"><input class="form-check-input" type="radio" name="rpAction" id="rp1" checked><label class="form-check-label fw-bold" for="rp1">리뷰 삭제</label></div>
					<div class="form-check"><input class="form-check-input" type="radio" name="rpAction" id="rp2"><label class="form-check-label" for="rp2">리뷰 숨김</label></div>
					<div class="form-check"><input class="form-check-input" type="radio" name="rpAction" id="rp3"><label class="form-check-label" for="rp3">반려 (문제 없음)</label></div>
				</div>
				<textarea class="form-control form-control-sm" rows="3" placeholder="처리 메모를 입력하세요" data-field="adminMemo"></textarea>
				<div class="form-check mt-2 small"><input class="form-check-input" type="checkbox" id="rpNotify"><label class="form-check-label" for="rpNotify">작성자에게 처리 결과 알림 보내기</label></div>
			</div>
			<div class="modal-footer">
				<span></span>
				<div class="d-flex gap-2">
					<button type="button" class="btn btn-line" data-bs-dismiss="modal">취소</button>
					<button type="button" class="btn btn-dark">처리 완료</button>
				</div>
			</div>
		</div>
	</div>
</div>
