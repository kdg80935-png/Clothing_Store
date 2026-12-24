<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [cards/admin] 상품 이미지 카드 : 대표 / 추가 이미지 (첫 칸 = 대표, 최대 5장) + 상세 이미지 (상세 설명을 이미지로)
  <jsp:include page="../../layout/cards/admin/imageCard.jsp"></jsp:include>
  상품 등록 · 수정 공용 (등록 : 빈 칸 / 수정 : 기존 상품 정보가 들어감)
  쓰는 곳 : 상품 등록 페이지 (pages/admin/productAdd.jsp) + 상품 수정 모달 (modals/admin/productEditModal.jsp)
  아래 버튼 : 등록 페이지 [등록] [취소] / 수정 모달은 모달 안에 있음
  ★ 정보 (DB 값 자리, data-field) : productImages (사진 있으면 칸 안에 사진, 없으면 +), detailImage (상세 설명 이미지)
  ☆ 고정 글자 : 대표 / 추가 이미지, 상세 이미지, 안내 문구
--%>
		<div class="pd-card">
			<h5 class="pd-title">상품 이미지</h5>
			<table class="pd-form">
				<tr>
					<th>대표 / 추가 이미지</th>
					<td class="d-flex gap-2" data-field="productImages">
						<label class="upload-slot pd-slot">+<input type="file" class="d-none"></label>
						<label class="upload-slot pd-slot">+<input type="file" class="d-none"></label>
						<label class="upload-slot pd-slot">+<input type="file" class="d-none"></label>
						<label class="upload-slot pd-slot">+<input type="file" class="d-none"></label>
						<label class="upload-slot pd-slot">+<input type="file" class="d-none"></label>
					</td>
				</tr>
				<tr>
					<th>상세 이미지</th>
					<td>
						<label class="upload-slot detail-slot" data-field="detailImage">+ 상세 설명 이미지 올리기<span>상품 설명 · 사이즈표를 한 장의 긴 이미지로 (jpg, png)</span><input type="file" class="d-none" accept="image/*"></label>
					</td>
				</tr>
			</table>
		</div>
