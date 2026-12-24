<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [cards/admin] 기본 정보 카드 : 카테고리(대분류 · 중분류) / 브랜드 / 상품명 / 사이즈 옵션
  (색상은 옵션으로 안 받음 → 상품명이나 상세 이미지에 '~ 색' 으로 / 상세 설명은 상품 이미지 카드에서 이미지로 올림)
  <jsp:include page="../../layout/cards/admin/basicInfoCard.jsp"></jsp:include>
  상품 등록 · 수정 공용 (등록 : 빈 칸 / 수정 : 기존 상품 정보가 들어감)
  쓰는 곳 : 상품 등록 페이지 (pages/admin/productAdd.jsp) + 상품 수정 모달 (modals/admin/productEditModal.jsp)
  아래 버튼 : 등록 페이지 [등록] [취소] / 수정 모달은 모달 안에 있음
  ★ 정보 (DB 값 자리, data-field) : categoryNo(대분류), subCategory(중분류), brand, productName, sizeList
  ☆ 고정 글자 : 항목 이름, 대분류 안내, 사이즈 추가
--%>
		<div class="pd-card">
			<h5 class="pd-title">기본 정보</h5>
			<table class="pd-form">
				<tr>
					<th>카테고리</th>
					<td class="d-flex gap-2 align-items-center">
						<select class="form-select form-select-sm" style="width:140px" data-field="categoryNo"><option>대분류</option><option>상의</option><option>하의</option><option>신발</option></select>
						<input type="text" class="form-control form-control-sm" style="width:140px" placeholder="중분류" data-field="subCategory">
						<span class="small text-gray ms-2">대분류: 상의 / 하의 / 신발</span>
					</td>
				</tr>
				<tr>
					<th>브랜드</th>
					<td><input type="text" class="form-control form-control-sm" style="max-width:240px" placeholder="브랜드" data-field="brand"></td>
				</tr>
				<tr>
					<th>상품명</th>
					<td><input type="text" class="form-control form-control-sm" style="max-width:420px" placeholder="상품명" data-field="productName"></td>
				</tr>
				<tr>
					<th>사이즈 옵션</th>
					<td class="d-flex flex-wrap gap-2 align-items-center">
						<span data-field="sizeList" class="d-flex gap-2"><span class="opt-chip">사이즈</span><span class="opt-chip">사이즈</span></span>
						<input type="text" class="form-control form-control-sm" style="width:110px" placeholder="사이즈 추가">
					</td>
				</tr>
			</table>
		</div>
