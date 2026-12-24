<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%--
  [cards/admin] 판매 정보 카드 : 판매가 / 할인 / 할인 기간 / 재고 수량 / 판매 상태
  <jsp:include page="../../layout/cards/admin/saleInfoCard.jsp"></jsp:include>
  상품 등록 · 수정 공용 (등록 : 빈 칸 / 수정 : 기존 상품 정보가 들어감)
  쓰는 곳 : 상품 등록 페이지 (pages/admin/productAdd.jsp) + 상품 수정 모달 (modals/admin/productEditModal.jsp)
  아래 버튼 : 등록 페이지 [등록] [취소] / 수정 모달은 모달 안에 있음
  날짜 칸 : 평소엔 시작일 / 종료일 글자, 누르면 날짜 달력 (type 이 text -> date 로 바뀜)
  ★ 정보 (DB 값 자리, data-field) : price, discountType, discountValue, discountStart, discountEnd, stock, status
  ☆ 고정 글자 : 항목 이름, 원 / % / 개, 할인 · 판매 상태 선택지
--%>
		<div class="pd-card">
			<h5 class="pd-title">판매 정보</h5>
			<table class="pd-form">
				<tr>
					<th>판매가</th>
					<td class="d-flex gap-2 align-items-center"><input type="text" class="form-control form-control-sm" style="width:140px" placeholder="판매가" data-field="price"> 원</td>
				</tr>
				<tr>
					<th>할인</th>
					<td class="d-flex gap-3 align-items-center">
						<span data-field="discountType">
							<span class="form-check form-check-inline"><input class="form-check-input" type="radio" name="discountType" id="dc1" checked><label class="form-check-label" for="dc1">없음</label></span>
							<span class="form-check form-check-inline"><input class="form-check-input" type="radio" name="discountType" id="dc2"><label class="form-check-label" for="dc2">정률(%)</label></span>
							<span class="form-check form-check-inline"><input class="form-check-input" type="radio" name="discountType" id="dc3"><label class="form-check-label" for="dc3">정액(원)</label></span>
						</span>
						<input type="text" class="form-control form-control-sm" style="width:100px" placeholder="할인값" data-field="discountValue"> %
					</td>
				</tr>
				<tr>
					<th>할인 기간</th>
					<td class="d-flex gap-2 align-items-center">
						<input type="text" placeholder="시작일" onfocus="this.type='date'" onblur="if(!this.value)this.type='text'" class="form-control form-control-sm" style="width:140px" data-field="discountStart"> ~
						<input type="text" placeholder="종료일" onfocus="this.type='date'" onblur="if(!this.value)this.type='text'" class="form-control form-control-sm" style="width:140px" data-field="discountEnd">
					</td>
				</tr>
				<tr>
					<th>재고 수량</th>
					<td class="d-flex gap-2 align-items-center"><input type="text" class="form-control form-control-sm" style="width:140px" placeholder="재고 수량" data-field="stock"> 개</td>
				</tr>
				<tr>
					<th>판매 상태</th>
					<td data-field="status">
						<span class="form-check form-check-inline"><input class="form-check-input" type="radio" name="saleStatus" id="st1" checked><label class="form-check-label" for="st1">판매중</label></span>
						<span class="form-check form-check-inline"><input class="form-check-input" type="radio" name="saleStatus" id="st2"><label class="form-check-label" for="st2">품절</label></span>
						<span class="form-check form-check-inline"><input class="form-check-input" type="radio" name="saleStatus" id="st3"><label class="form-check-label" for="st3">숨김</label></span>
					</td>
				</tr>
			</table>
		</div>
