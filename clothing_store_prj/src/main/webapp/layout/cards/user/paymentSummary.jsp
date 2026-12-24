<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [cards] 결제 금액 요약 박스
  <jsp:include page="../../layout/cards/user/paymentSummary.jsp">
    <jsp:param name="title" value="최종 결제 금액"/>
    <jsp:param name="productPrice" value="26,500원"/>
    <jsp:param name="deliveryFee" value="3,000원"/>
    <jsp:param name="totalPrice" value="29,500원"/>
    <jsp:param name="buttonText" value="29,500원 결제하기"/>
    <jsp:param name="agree" value="true"/>          (동의 체크박스 보이기)
  </jsp:include>
  ★ 정보 (DB 값 자리, data-field) : productPrice, deliveryFee, totalPrice
  ☆ 고정 글자 : 상품 금액, 배송비, 총 결제금액, 동의 문구 (제목 · 버튼 글자는 param)
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<div class="pay-summary">
			<h5>${empty param.title ? '결제 예정 금액' : param.title}</h5>
			<div class="row2"><span>상품 금액</span><span><span data-field="productPrice">${empty param.productPrice ? '0원' : param.productPrice}</span></span></div>
			<div class="row2"><span>배송비</span><span><span data-field="deliveryFee">${empty param.deliveryFee ? '0원' : param.deliveryFee}</span></span></div>
			<div class="total"><span class="fw-bold">총 결제금액</span><strong><span data-field="totalPrice">${empty param.totalPrice ? '0원' : param.totalPrice}</span></strong></div>
			<div class="small text-gray mb-3 ${param.agree eq 'true' ? '' : 'd-none'}">
				<div class="form-check"><input class="form-check-input" type="checkbox" id="agree1"><label class="form-check-label" for="agree1">주문 내용을 확인했으며 결제에 동의합니다</label></div>
				<div class="form-check"><input class="form-check-input" type="checkbox" id="agree2"><label class="form-check-label" for="agree2">[필수] 개인정보 수집 · 이용 동의</label></div>
			</div>
			<button type="button" class="btn btn-dark w-100 py-3">${empty param.buttonText ? '주문하기' : param.buttonText}</button>
		</div>
