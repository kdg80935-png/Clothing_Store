<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 문의 형식 : 문의 카테고리 · 유형 / 비밀글 아이콘 / 제목 / 답변 상태 / 날짜 (작성자 아이디는 안 보여줌)
                         제목 누르면 펼침 : 문의 내용 + 답변 (부트스트랩 collapse)
  <jsp:include page="../../layout/fragments/user/inquiryItem.jsp">
    <jsp:param name="no" value="2"/>                   한 화면에 여러 개면 1, 2, 3 ... 다르게
    <jsp:param name="category" value="상품 문의"/>          상품 문의 / 기타 문의
    <jsp:param name="type" value="사이즈 문의"/>
    <jsp:param name="title" value="언제 받을 수 있나요?"/>
    <jsp:param name="status" value="답변대기"/>         답변대기 -> 답변 칸 숨김
    <jsp:param name="date" value="26.12.20"/>
    <jsp:param name="content" value="문의 내용"/>
    <jsp:param name="answer" value="답변 내용"/>
    <jsp:param name="answerDate" value="26.12.21"/>
    <jsp:param name="secret" value="true"/>            비밀글 아이콘
  </jsp:include>
  ★ 정보 (DB 값 자리, data-field) : inquiryNo, inquiryCategory, inquiryType, isSecret, title, status, regDate, content, answer, answerDate
  ☆ 고정 글자 : 관리자 답변
  기본 화면 : 사진 없음 아이콘 + 항목 이름 자리 표시 (DB 에서 select 한 값이 들어갈 자리)
--%>
		<c:set var="no" value="${empty param.no ? '1' : param.no}"/>
		<c:set var="status" value="${empty param.status ? '답변완료' : param.status}"/>
		<div class="inquiry-item" data-field="inquiryNo">
			<a class="head" data-bs-toggle="collapse" href="#inquiry${no}" role="button" aria-expanded="false">
				<div class="small text-gray"><span data-field="inquiryCategory">${empty param.category ? '문의 카테고리' : param.category}</span> · <span data-field="inquiryType">${empty param.type ? '문의 유형' : param.type}</span></div>
				<div class="fw-bold my-1">
					<svg data-field="isSecret" class="${param.secret eq 'true' ? '' : 'd-none'}" width="13" height="13" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4"/></svg>
					<span data-field="title">${empty param.title ? '문의 제목' : param.title}</span>
				</div>
				<div class="small text-gray"><b data-field="status" class="${status eq '답변완료' ? 'text-dark' : ''}">${status}</b> · <span data-field="regDate">${empty param.date ? '날짜' : param.date}</span></div>
			</a>
			<div class="collapse" id="inquiry${no}">
				<div class="detail">
					<div><span data-field="content">${empty param.content ? '문의 내용' : param.content}</span></div>
					<div class="answer ${status eq '답변완료' ? '' : 'd-none'}">
						<div class="fw-bold mb-1">관리자 답변 <span class="text-gray fw-normal ms-1"><span data-field="answerDate">${empty param.answerDate ? '날짜' : param.answerDate}</span></span></div>
						<div><span data-field="answer">${empty param.answer ? '답변 내용' : param.answer}</span></div>
					</div>
				</div>
			</div>
		</div>
