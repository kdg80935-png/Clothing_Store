<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals/admin] 리뷰상세 : 상품 / 작성자 · 평점 · 신고 / 리뷰 내용 + 상태 변경
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/admin/reviewDetailModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#reviewDetailModal">열기</button>
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    이 화면 전용이라 항목 이름이나 칸을 바꾸려면 이 파일에서 바로 고치기
    들어가는 정보 : reviewNo(숨김), productImage, brand, productName, option, memberId, regDate, rating, reportCount, content, status
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시
--%>
<div class="modal fade adm-modal ui-modal ui-modal-wide-btn" id="reviewDetailModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:640px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">리뷰 상세</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="reviewNo">
				<div class="info-box">
					<div class="thumb" style="width:56px;height:56px"><img src="${pageContext.request.contextPath}/layout/common/images/no_image.svg" alt="" data-field="productImage"></div>
					<div class="flex-fill small">
						<div class="fw-bold" data-field="brand">브랜드</div>
						<div class="text-gray" data-field="productName">상품명</div>
						<div class="text-gray">구매 옵션 : <span data-field="option">사이즈</span></div>
					</div>
				</div>
				<table class="detail-table mt-3">
					<tr><th>작성자</th><td data-field="memberId" class="text-gray">작성자</td><th>작성일</th><td data-field="regDate" class="text-gray">작성일</td></tr>
					<tr><th>평점</th><td data-field="rating" class="text-gray">평점</td><th>신고</th><td data-field="reportCount" class="text-gray">신고 수</td></tr>
				</table>
				<div class="sec-title">리뷰 내용</div>
				<div class="text-box text-gray" data-field="content">리뷰 내용</div>
				<div class="sec-title">상태 변경</div>
				<!-- 지금 상태(status)에 맞는 라디오 checked -->
				<div data-field="status">
					<div class="form-check form-check-inline"><input class="form-check-input" type="radio" name="rvStatus" id="rv1" checked><label class="form-check-label" for="rv1">정상</label></div>
					<div class="form-check form-check-inline"><input class="form-check-input" type="radio" name="rvStatus" id="rv3"><label class="form-check-label" for="rv3">삭제</label></div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-dark">저장</button>
			</div>
		</div>
	</div>
</div>
