<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [modals/admin] 상품 수정 : 기본 정보 / 판매 정보 / 상품 이미지 카드 (상품 등록 화면과 같은 카드)
  상품 목록 페이지 맨 아래에 include : <jsp:include page="../../layout/modals/admin/productEditModal.jsp"></jsp:include>
  여는 버튼 : 목록 카드의 수정 버튼에 data-bs-toggle="modal" data-bs-target="#productEditModal"
  ★ 정보 모달 : 목록에서 누른 상품 정보가 들어감 (백엔드 단계)
    들어가는 정보 : productNo(숨김) + 세 카드의 data-field (categoryNo, subCategory, brand, productName, sizeList,
                   price, discountType, discountValue, discountStart, discountEnd, stock, status, productImages, detailImage)
  아래 버튼 : [상품 삭제] ...... [취소] [수정 저장]
--%>
<div class="modal fade adm-modal ui-modal" id="productEditModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable modal-xl">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">상품 수정</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body" style="background:#f5f5f5">
				<input type="hidden" data-field="productNo">
				<jsp:include page="/layout/cards/admin/basicInfoCard.jsp"></jsp:include>
				<jsp:include page="/layout/cards/admin/saleInfoCard.jsp"></jsp:include>
				<jsp:include page="/layout/cards/admin/imageCard.jsp"></jsp:include>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-red-line">상품 삭제</button>
				<div class="d-flex gap-2">
					<button type="button" class="btn btn-line" data-bs-dismiss="modal">취소</button>
					<button type="button" class="btn btn-dark">수정 저장</button>
				</div>
			</div>
		</div>
	</div>
</div>
