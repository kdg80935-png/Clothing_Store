<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  [modals] 옵션 변경 (장바구니)
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/user/optionModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#optionModal">열기</button>
  바꿀 수 있는 값 (jsp:param)
    img (common/images/product 안 경로) / brand / name / price
    sizes = S|M|L|XL   selected = 선택된 사이즈   soldout = 품절 사이즈
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    hidden input (data-field) = 누른 항목 번호 (저장할 때 같이 보냄)
    들어가는 정보 : cartNo, optionNo, productImage, brand, productName, price, sizeList(재고 없는 건 off), quantity, totalPrice
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시 → param 이나 DB 값이 들어오면 실제 값
--%>
<div class="modal fade" id="optionModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:440px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">옵션 변경</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="cartNo"><input type="hidden" data-field="optionNo">
				<div class="modal-product">
					<div class="thumb"><img data-field="productImage" src="${pageContext.request.contextPath}/layout/common/images/${empty param.img ? 'no_image.svg' : 'product/'}${param.img}" alt=""></div>
					<div><div class="fw-bold small" data-field="brand">${empty param.brand ? '브랜드' : param.brand}</div><div class="small text-gray" data-field="productName">${empty param.name ? '상품명' : param.name}</div><div class="fw-bold small" data-field="price">${empty param.price ? '가격' : param.price}</div></div>
				</div>
				<div class="d-flex justify-content-between"><label class="form-label small fw-bold">사이즈</label><span class="small text-gray">재고 없는 사이즈는 선택 불가</span></div>
				<div class="size-buttons mb-3" data-field="sizeList">
					<!-- 라디오 + 라벨 : 누르면 하나만 선택됨 (JS 없이 CSS 로 표시) / 지금 사이즈 = checked, 재고 없음 = disabled -->
					<c:forTokens var="sz" items="${empty param.sizes ? 'S|M|L|XL|XXL|XXXL' : param.sizes}" delims="|" varStatus="st">
					<input type="radio" class="btn-check" name="optSize" id="optSize${st.index}" value="${sz}" ${sz eq param.selected ? 'checked' : ''} ${sz eq param.soldout ? 'disabled' : ''}><label for="optSize${st.index}">${sz}</label>
					</c:forTokens>
				</div>
				<div class="d-flex justify-content-between align-items-center">
					<label class="form-label small fw-bold m-0">수량</label>
					<div class="qty"><button type="button" onclick="var i=this.nextElementSibling; i.value=Math.max(1, (+i.value || 1) - 1)">&minus;</button><input type="text" value="1" readonly data-field="quantity"><button type="button" onclick="var i=this.previousElementSibling; i.value=(+i.value || 0) + 1">+</button></div>
				</div>
				<div class="d-flex justify-content-between align-items-baseline border-top mt-3 pt-3">
					<span class="small">총 <span data-field="quantity">1</span>개</span><strong class="fs-5" data-field="totalPrice">${empty param.price ? '총 금액' : param.price}</strong>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-dark">변경</button>
			</div>
		</div>
	</div>
</div>
