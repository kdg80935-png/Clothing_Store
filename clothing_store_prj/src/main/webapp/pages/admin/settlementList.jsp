<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[관리자] 정산 조회 : 사이드메뉴(정산 조회) + 바디"
%>
<%
// 한글 param (jsp:param value="장바구니" 등) 이 ??? 로 깨지지 않게 : include 보다 먼저
request.setCharacterEncoding("UTF-8");
%>
<!DOCTYPE html>
<html lang="ko" data-bs-theme="light">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="">
<title>정산 조회 | 입고 관리자</title>
<jsp:include page="../../layout/fragments/common/externalLink.jsp"></jsp:include>
<jsp:include page="../../layout/fragments/common/commonDesign.jsp"></jsp:include>

<style type="text/css">

</style>

<!-- jQuery CDN -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
$(function(){
	
});//ready

</script>
</head>

<body>
	<div class="admin-layout">
		<jsp:include page="../../layout/fragments/admin/sideBar.jsp"><jsp:param name="menu" value="정산 조회"/></jsp:include>
		<main class="admin-body">
			<!-- 바디 : 정산 조회 -->

		</main>
	</div>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>
