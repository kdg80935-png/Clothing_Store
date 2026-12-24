<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 리뷰 형식 : 별 / 날짜 / 구매 옵션 / 내용 / 신고 (작성자 아이디는 안 보여줌)
  <jsp:include page="../../layout/fragments/user/reviewItem.jsp">
    <jsp:param name="star" value="5"/>               (1 ~ 5)
    <jsp:param name="date" value="2026.12.20"/>
    <jsp:param name="option" value="M 구매"/>
    <jsp:param name="content" value="배송 빨라요"/>
  </jsp:include>
  신고 -> modals/reviewReportModal.jsp 열림
  ★ 정보 (DB 값 자리, data-field) : reviewNo, rating, regDate, option, content
  ☆ 고정 글자 : 신고
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="star" value="${empty param.star ? '0' : param.star}"/>
		<div class="review-item" data-field="reviewNo">
			<div class="avatar"><img src="${pageContext.request.contextPath}/layout/common/images/default_profile.svg" alt="" width="40" height="40"></div>
			<div class="flex-fill">
				<div><span class="stars" data-field="rating"><c:forEach var="i" begin="1" end="5"><span class="${i le star ? '' : 'off'}">&#9733;</span></c:forEach></span> <span class="small text-gray ms-1"><span data-field="regDate">${empty param.date ? '날짜' : param.date}</span></span></div>
				<div class="small text-gray mt-1"><span data-field="option">${empty param.option ? '구매 옵션' : param.option}</span></div>
				<p class="my-2"><span data-field="content">${empty param.content ? '리뷰 내용' : param.content}</span></p>
				<div class="d-flex gap-3 align-items-center small">
					<a href="javascript:void(0)" class="text-gray" data-bs-toggle="modal" data-bs-target="#reviewReportModal">신고</a>
				</div>
			</div>
		</div>
