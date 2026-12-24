<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals/admin] 문의상세 : 상품 / 작성자 · 문의 카테고리 · 유형 · 공개 여부 / 문의 내용 / 답변 (등록 · 수정 숨기기)
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/admin/inquiryDetailModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#inquiryDetailModal">열기</button>
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    이 화면 전용이라 항목 이름이나 칸을 바꾸려면 이 파일에서 바로 고치기
    들어가는 정보 : inquiryNo(숨김), productImage, brand, productName, memberId, regDate, inquiryCategory, inquiryType, isSecret, content, status, answerDate, answer
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시
  문의 카테고리 : 상품 문의 → 위 상품 칸 보임 / 기타 문의 → 상품 칸(info-box) 에 d-none
  숨기기 방식 : 답변 있음 → 제목 답변 수정 + 답변완료 + 아래 [수정 저장]
               답변 없음 → 제목 답변 등록 + 답변대기 + 아래 [답변 등록] (수정 저장 숨김)
--%>
<div class="modal fade adm-modal ui-modal" id="inquiryDetailModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:600px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">문의 상세</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="inquiryNo">
				<!-- 상품 칸 : 기타 문의면 d-none -->
				<div class="info-box" data-field="product">
					<div class="thumb" style="width:56px;height:56px"><img src="${pageContext.request.contextPath}/layout/common/images/no_image.svg" alt="" data-field="productImage"></div>
					<div class="flex-fill small">
						<div class="fw-bold" data-field="brand">브랜드</div>
						<div class="text-gray" data-field="productName">상품명</div>
					</div>
				</div>
				<table class="detail-table mt-3">
					<tr><th>작성자</th><td data-field="memberId" class="text-gray">작성자</td><th>작성일</th><td data-field="regDate" class="text-gray">작성일</td></tr>
					<tr><th>문의 카테고리</th><td data-field="inquiryCategory" class="text-gray">상품 / 기타</td><th>문의 유형</th><td data-field="inquiryType" class="text-gray">문의 유형</td></tr>
					<tr><th>공개 여부</th><td data-field="isSecret" class="text-gray" colspan="3">공개 여부</td></tr>
				</table>
				<div class="sec-title">문의 내용</div>
				<div class="text-box text-gray" data-field="content">문의 내용</div>

				<!-- 답변 : 답변 있음 = "답변 수정" + 답변완료 / 답변 없음 = "답변 등록" + 답변대기 (하나는 d-none) -->
				<div class="sec-title d-flex align-items-center gap-2">
					<span>답변 수정</span><span class="d-none">답변 등록</span>
					<span class="badge-dark" data-field="status">답변완료</span>
					<span class="small text-gray fw-normal">최초 답변 <span data-field="answerDate">날짜</span> · 관리자</span>
				</div>
				<textarea class="form-control form-control-sm" rows="6" placeholder="답변 내용" data-field="answer"></textarea>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-red-line me-auto">문의 삭제</button>
				<button type="button" class="btn btn-dark">수정 저장</button>
				<button type="button" class="btn btn-dark d-none">답변 등록</button>
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">닫기</button>
			</div>
		</div>
	</div>
</div>
