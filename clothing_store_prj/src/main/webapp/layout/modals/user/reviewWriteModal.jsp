<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  [modals] 리뷰 작성 · 수정 (한 모달) : 상품 / 별점 / 내용 / 사진
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/user/reviewWriteModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#reviewWriteModal">열기</button>
  작성·수정 구분 : 제목과 버튼 글자만 다름 ("리뷰 작성 / 등록" 과 "리뷰 수정 / 수정 완료" 중 하나 숨기기)
  바꿀 수 있는 값 (jsp:param)
    mode = edit : 리뷰 수정 (제목 리뷰 수정, 버튼 수정 완료) / 기본 : 리뷰 작성
    img (common/images/product 안 경로) / brand / name
  작성 · 수정 둘 다 쓰는 화면이면 id 가 같아서 하나만 include 하고 mode 로 구분
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    hidden input (data-field) = 누른 항목 번호 (저장할 때 같이 보냄)
    들어가는 정보 : 작성 : orderItemNo, productImage, brand, productName / 수정 : + reviewNo, rating, content, reviewImages
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시 → param 이나 DB 값이 들어오면 실제 값
--%>
<div class="modal fade" id="reviewWriteModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:460px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">${param.mode eq 'edit' ? '리뷰 수정' : '리뷰 작성'}</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="orderItemNo"><input type="hidden" data-field="reviewNo">
				<div class="modal-product">
					<div class="thumb"><img data-field="productImage" src="${pageContext.request.contextPath}/layout/common/images/${empty param.img ? 'no_image.svg' : 'product/'}${param.img}" alt=""></div>
					<div><div class="fw-bold small" data-field="brand">${empty param.brand ? '브랜드' : param.brand}</div><div class="small text-gray" data-field="productName">${empty param.name ? '상품명' : param.name}</div></div>
				</div>
				<label class="form-label small fw-bold">평점</label>
				<!-- 별점 : 라디오 5개 (누른 별까지 채워짐, JS 없음) / 수정할 때는 기존 점수에 checked -->
				<div class="mb-3 d-flex align-items-center gap-2">
					<div class="star-rate" data-field="rating"><c:forEach var="i" begin="1" end="5"><input type="radio" name="rvStar" id="rvStar${6 - i}" value="${6 - i}"><label for="rvStar${6 - i}">&#9733;</label></c:forEach></div>
					<span class="small text-gray">별점을 눌러 주세요</span>
				</div>
				<label class="form-label small fw-bold">리뷰 내용</label>
				<textarea class="form-control" rows="5" data-field="content" placeholder="상품에 대한 솔직한 리뷰를 남겨 주세요 (10자 이상)"></textarea>
				<div class="small text-gray text-end mt-1 mb-2">0 / 1000</div>
				<label class="form-label small fw-bold">사진 (최대 3장)</label>
				<div class="d-flex gap-2" data-field="reviewImages">
					<label class="upload-slot">+<input type="file" class="d-none"></label>
					<label class="upload-slot">+<input type="file" class="d-none"></label>
					<label class="upload-slot">+<input type="file" class="d-none"></label>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-dark">${param.mode eq 'edit' ? '수정 완료' : '등록'}</button>
			</div>
		</div>
	</div>
</div>
