<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  [modals] 문의하기 : 문의 카테고리(상품 / 기타) / 문의 유형 / 제목 / 내용 / 비밀글
  페이지 맨 아래에 include : <jsp:include page="../../layout/modals/user/inquiryModal.jsp"></jsp:include>
  여는 버튼 : <button data-bs-toggle="modal" data-bs-target="#inquiryModal">열기</button>
  바꿀 수 있는 값 (jsp:param)
    img (common/images/product 안 경로) / brand / name
    category = 기타 : 상품 말고 다른 문의 (마이페이지 문의내역에서) → 제목 1:1 문의하기, 상품 칸 숨김
               (기본 = 상품 : 상품 상세에서 → 제목 상품 문의하기, 상품 칸 보임)
    types = 사이즈 문의|재입고 문의|...   (문의 유형, 기본은 카테고리마다 다름)
  ★ 정보 모달 : 목록에서 누른 항목 정보가 들어감 (백엔드 단계)
    data-field="이름" 이 붙은 칸 = DB 값이 들어갈 자리 / 지금 글자는 자리 표시 (값 넣을 때 회색 text-gray 는 빼기)
    hidden input (data-field) = 누른 항목 번호 (저장할 때 같이 보냄)
    mode = edit : 마이페이지에서 내 문의 수정 (제목 문의 수정, 버튼 수정 완료)
    들어가는 정보 : 문의하기 : inquiryCategory, (상품 문의만) productNo, productImage, brand, productName / 수정 : + inquiryNo, inquiryType, title, content, isSecret
  기본 화면 : 사진 없음 아이콘 + 항목 이름(회색) 자리 표시 → param 이나 DB 값이 들어오면 실제 값
--%>
<c:set var="etc" value="${param.category eq '기타'}"/>
<div class="modal fade" id="inquiryModal" tabindex="-1" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" style="max-width:460px">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">${param.mode eq 'edit' ? '문의 수정' : (etc ? '1:1 문의하기' : '상품 문의하기')}</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="닫기"></button>
			</div>
			<div class="modal-body">
				<input type="hidden" data-field="inquiryCategory" value="${etc ? '기타 문의' : '상품 문의'}"><input type="hidden" data-field="productNo"><input type="hidden" data-field="inquiryNo">
				<div class="modal-product ${etc ? 'd-none' : ''}">
					<div class="thumb"><img data-field="productImage" src="${pageContext.request.contextPath}/layout/common/images/${empty param.img ? 'no_image.svg' : 'product/'}${param.img}" alt=""></div>
					<div><div class="fw-bold small" data-field="brand">${empty param.brand ? '브랜드' : param.brand}</div><div class="small text-gray" data-field="productName">${empty param.name ? '상품명' : param.name}</div></div>
				</div>
				<label class="form-label small fw-bold">문의 유형</label>
				<select class="form-select mb-3" data-field="inquiryType"><c:forTokens var="t" items="${not empty param.types ? param.types : (etc ? '배송 문의|주문 · 결제 문의|교환 · 반품 문의|회원 문의|기타' : '사이즈 문의|재입고 문의|상품 상세 문의|기타')}" delims="|"><option>${t}</option></c:forTokens></select>
				<label class="form-label small fw-bold">제목</label>
				<input type="text" class="form-control mb-3" data-field="title" placeholder="제목을 입력해 주세요">
				<label class="form-label small fw-bold">문의 내용</label>
				<textarea class="form-control" rows="5" data-field="content" placeholder="문의 내용을 입력해 주세요"></textarea>
				<div class="form-check mt-2"><input class="form-check-input" type="checkbox" id="secretChk" data-field="isSecret"><label class="form-check-label" for="secretChk">비밀글로 문의하기</label></div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-line" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-dark">${param.mode eq 'edit' ? '수정 완료' : '등록'}</button>
			</div>
		</div>
	</div>
</div>
