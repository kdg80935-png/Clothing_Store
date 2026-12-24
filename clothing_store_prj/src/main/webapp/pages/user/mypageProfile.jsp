<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[사용자] 마이페이지 회원정보 수정 : 헤더2 (위배너) + 바디 + 푸터"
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
<title>마이페이지 회원정보 수정 | 입고</title>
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
	<header>
		<jsp:include page="../../layout/fragments/user/naviBar.jsp"><jsp:param name="menu" value="마이페이지"/></jsp:include>
	</header>
	<main>
		<div class="site-container site-body">
			<!-- 바디 : 마이페이지 회원정보 수정 -->

		</div>
		<!-- FOOTER -->
		<footer class="site-container site-footer">
		<jsp:include page="../../layout/fragments/user/footer.jsp"></jsp:include>
		</footer>
	</main>

	<!-- 모달 : 이 화면에서 쓰는 것만 include -->

	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>
