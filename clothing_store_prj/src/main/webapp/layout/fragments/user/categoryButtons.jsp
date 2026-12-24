<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--
  [fragments] 카테고리 버튼
  <jsp:include page="../../layout/fragments/user/categoryButtons.jsp"><jsp:param name="active" value="상의"/></jsp:include>
  바꿀 수 있는 값
    items  = 전체|상의|하의|신발   버튼 글자
    active = 상의                 처음에 진하게 보일 버튼 (기본 : 첫 번째) → 누르면 누른 버튼이 진하게 (라디오, JS 없음)
    group  = wishCat              한 화면에 두 번 쓰면 이름을 다르게 (기본 cat)
  ★ 정보 (DB 값 자리, data-field) : 없음
  ☆ 고정 글자 : 없음 (버튼 글자 items param)
--%>
		<c:set var="grp" value="${empty param.group ? 'cat' : param.group}"/>
		<div class="d-flex gap-2 mb-3">
			<c:forTokens var="it" items="${empty param.items ? '전체|상의|하의|신발' : param.items}" delims="|" varStatus="st">
			<input type="radio" class="btn-check" name="${grp}" id="${grp}${st.index}" value="${it}" ${(empty param.active and st.first) or param.active eq it ? 'checked' : ''}><label class="btn-pill" for="${grp}${st.index}">${it}</label>
			</c:forTokens>
		</div>
