<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 마이페이지 상단 : 뒤로가기 + 마이페이지 + 타이틀
  <jsp:include page="../../layout/fragments/user/mypageTop.jsp"><jsp:param name="title" value="주문내역"/></jsp:include>
  바꿀 수 있는 값 : title (타이틀), back (뒤로가기 글자, 기본 마이페이지)
  ★ 정보 (DB 값 자리, data-field) : 없음
  ☆ 고정 글자 : 마이페이지 (제목은 param)
--%>
		<div class="mypage-top">
			<a href="javascript:void(0)" class="back">&lsaquo; ${empty param.back ? '마이페이지' : param.back}</a>
			<h2>${empty param.title ? '타이틀' : param.title}</h2>
		</div>
