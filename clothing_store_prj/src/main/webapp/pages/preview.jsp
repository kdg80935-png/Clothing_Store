<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8" info="[확인용] 공통 화면 모음 : layout 안 fragments · cards · modals 를 한 페이지에서 보기 (제출 전에 지워도 됨)"
%>
<%
// 한글 param (jsp:param value="장바구니" 등) 이 ??? 로 깨지지 않게 : include 보다 먼저
request.setCharacterEncoding("UTF-8");
%>
<%--
  [확인용 페이지] 주소 : http://localhost:포트/clothing_store_prj/pages/preview.jsp
  - layout 안 조각을 실제 include 로 불러와서 보여줌 → JSP 를 고치면 새로고침(F5)만 하면 바로 반영
  - 모달은 아래 버튼으로 열기
  - 화면이 아니라 확인용이라 pages/user, pages/admin 밖에 둠 (경로 ../layout/...)
--%>
<!DOCTYPE html>
<html lang="ko" data-bs-theme="light">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>공통 화면 모음 (확인용)</title>
<jsp:include page="../layout/fragments/common/externalLink.jsp"></jsp:include>
<jsp:include page="../layout/fragments/common/commonDesign.jsp"></jsp:include>
<style>
body{background:#e9e9e9}
.g-top{background:#222;color:#fff;padding:18px 0}
.g-top .site-container{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:12px}
.g-top h1{font-size:20px;font-weight:700;margin:0}
.g-top p{margin:2px 0 0;font-size:12px;color:#bbb}
.g-nav{position:sticky;top:0;z-index:1000;background:#fff;border-bottom:1px solid #ddd}
.g-nav .site-container{display:flex;gap:24px;height:48px;align-items:center}
.g-nav a{font-weight:600;color:#444}
.g-sec h2{font-size:24px;font-weight:800;margin:40px 0 14px}
.g-item{background:#fff;border:1px solid #d6d6d6;border-radius:8px;margin-bottom:18px;overflow:hidden}
.g-head{display:flex;flex-wrap:wrap;gap:6px 14px;align-items:baseline;padding:10px 16px;border-bottom:1px solid #e3e3e3;background:#fafafa}
.g-head b{font-size:14px}
.g-head code{font-size:12px;color:#8a8a8a}
.g-box{overflow-x:auto}
.g-lead{font-size:14px;color:#666}
.g-mgroup h3{font-size:15px;font-weight:700;margin:18px 0 8px}
.g-mbtns{display:flex;flex-wrap:wrap;gap:8px}
.g-mbtns .btn{display:flex;flex-direction:column;align-items:flex-start;padding:10px 14px;min-width:200px;text-align:left}
.g-mbtns small{font-size:11px;color:#999;font-weight:400;margin-top:2px}
@media (prefers-reduced-motion:reduce){*,*::before,*::after{animation:none!important;transition:none!important}}
</style>
</head>
<body>
	<header class="g-top"><div class="site-container"><div><h1>입고 공통 화면 모음</h1><p>확인용 페이지 · layout 안 fragments · cards · modals (회색 글자 = 자리 표시)</p></div></div></header>
	<nav class="g-nav"><div class="site-container"><a href="#fragments">fragments</a><a href="#cards">cards</a><a href="#modals">modals</a></div></nav>
	<main class="site-container pb-5">
	<section id="fragments" class="g-sec"><h2>fragments</h2>
		<article class="g-item">
			<div class="g-head"><b>위배너</b><code>layout/fragments/user/naviBar.jsp</code></div>
			<div class="g-box" style="background:#fff"><jsp:include page="../layout/fragments/user/naviBar.jsp"></jsp:include></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>위배너 · 지금 페이지 (menu=장바구니) · 로그인 상태</b><code>layout/fragments/user/naviBar.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="menu" value="장바구니"/&gt;<br>&nbsp;&nbsp;&lt;jsp:param name="login" value="true"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><jsp:include page="../layout/fragments/user/naviBar.jsp"><jsp:param name="menu" value="장바구니"/><jsp:param name="login" value="true"/></jsp:include></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>위배너 · 메뉴 숨김 (로그인 화면)</b><code>layout/fragments/user/naviBar.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="hideMenu" value="true"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><jsp:include page="../layout/fragments/user/naviBar.jsp"><jsp:param name="hideMenu" value="true"/></jsp:include></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>위배너 · 홈 (☰ 누르면 왼쪽 카테고리 메뉴)</b><code>layout/fragments/user/naviBar.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="category" value="true"/&gt;<br>→ layout/fragments/user/categoryMenu.jsp 같이 들어감</code></div>
			<div class="g-box" style="background:#fff"><jsp:include page="../layout/fragments/user/naviBar.jsp"><jsp:param name="category" value="true"/></jsp:include></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>검색창 + 탭 (검색창을 누르면 패널이 열려요)</b><code>layout/fragments/user/searchBar.jsp</code></div>
			<div class="g-box" style="background:#fff"><div style="min-height:120px"><jsp:include page="../layout/fragments/user/searchBar.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>Carousel · 홈</b><code>layout/fragments/user/myCarousel.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container py-3"><jsp:include page="../layout/fragments/user/myCarousel.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>Carousel · 상품 상세 크기</b><code>layout/fragments/user/myCarousel.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="id" value="productCarousel"/&gt;<br>&nbsp;&nbsp;&lt;jsp:param name="width" value="420px"/&gt;<br>&nbsp;&nbsp;&lt;jsp:param name="height" value="420px"/&gt;<br>&nbsp;&nbsp;&lt;jsp:param name="fit" value="contain"/&gt;<br>&nbsp;&nbsp;&lt;jsp:param name="banners" value="no_image.svg|no_image.svg"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container py-3"><jsp:include page="../layout/fragments/user/myCarousel.jsp"><jsp:param name="id" value="productCarousel"/><jsp:param name="width" value="420px"/><jsp:param name="height" value="420px"/><jsp:param name="fit" value="contain"/><jsp:param name="banners" value="no_image.svg|no_image.svg"/></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>카테고리 버튼</b><code>layout/fragments/user/categoryButtons.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container py-3"><jsp:include page="../layout/fragments/user/categoryButtons.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>마이페이지 상단</b><code>layout/fragments/user/mypageTop.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="title" value="주문내역"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container"><jsp:include page="../layout/fragments/user/mypageTop.jsp"><jsp:param name="title" value="주문내역"/></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>주문 상태 요약</b><code>layout/fragments/user/orderSummary.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container py-3"><jsp:include page="../layout/fragments/user/orderSummary.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>장바구니 상품 행</b><code>layout/fragments/user/cartRow.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container" style="max-width:860px"><jsp:include page="../layout/fragments/user/cartRow.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>장바구니 상품 행 · 주문/결제 (readonly)</b><code>layout/fragments/user/cartRow.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="readonly" value="true"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container" style="max-width:860px"><jsp:include page="../layout/fragments/user/cartRow.jsp"><jsp:param name="readonly" value="true"/></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>리뷰 형식</b><code>layout/fragments/user/reviewItem.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container" style="max-width:860px"><jsp:include page="../layout/fragments/user/reviewItem.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>문의 형식 (제목을 누르면 펼쳐져요)</b><code>layout/fragments/user/inquiryItem.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="no" value="g1"/&gt;<br>&nbsp;&nbsp;&lt;jsp:param name="secret" value="true"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><div class="site-container" style="max-width:860px"><jsp:include page="../layout/fragments/user/inquiryItem.jsp"><jsp:param name="no" value="g1"/><jsp:param name="secret" value="true"/></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>페이지 번호 (사용자 · 관리자 공용)</b><code>layout/fragments/common/pagination.jsp</code></div>
			<div class="g-box" style="background:#fff"><jsp:include page="../layout/fragments/common/pagination.jsp"></jsp:include></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>푸터</b><code>layout/fragments/user/footer.jsp</code></div>
			<div class="g-box" style="background:#fff"><footer class="site-container site-footer"><jsp:include page="../layout/fragments/user/footer.jsp"></jsp:include></footer></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>관리자 사이드메뉴 (menu=주문 조회)</b><code>layout/fragments/admin/sideBar.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="menu" value="주문 조회"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><div style="display:flex;height:640px"><jsp:include page="../layout/fragments/admin/sideBar.jsp"><jsp:param name="menu" value="주문 조회"/></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>관리자 검색 · 초기화 버튼</b><code>layout/fragments/admin/searchButtons.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="py-2"><jsp:include page="../layout/fragments/admin/searchButtons.jsp"></jsp:include></div></div>
		</article>
	</section>
	<section id="cards" class="g-sec"><h2>cards</h2>
		<article class="g-item">
			<div class="g-head"><b>상품 카드</b><code>layout/cards/user/productCard.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="product-grid p-3" style="grid-template-columns:repeat(4,minmax(0,1fr));max-width:900px"><jsp:include page="../layout/cards/user/productCard.jsp"></jsp:include><jsp:include page="../layout/cards/user/productCard.jsp"></jsp:include><jsp:include page="../layout/cards/user/productCard.jsp"></jsp:include><jsp:include page="../layout/cards/user/productCard.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>상품 카드 · 하트 (관심상품)</b><code>layout/cards/user/productCard.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="heart" value="true"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><div class="p-3" style="width:220px"><jsp:include page="../layout/cards/user/productCard.jsp"><jsp:param name="heart" value="true"/></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>주문내역 카드 (배송완료)</b><code>layout/cards/user/orderCard.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="p-3" style="max-width:860px"><jsp:include page="../layout/cards/user/orderCard.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>주문내역 카드 (배송중)</b><code>layout/cards/user/orderCard.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="status" value="배송중"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><div class="p-3" style="max-width:860px"><jsp:include page="../layout/cards/user/orderCard.jsp"><jsp:param name="status" value="배송중"/></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>리뷰내역 카드</b><code>layout/cards/user/reviewHistoryCard.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="p-3" style="max-width:860px"><jsp:include page="../layout/cards/user/reviewHistoryCard.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>결제 금액 요약 박스</b><code>layout/cards/user/paymentSummary.jsp</code></div>
			<div class="g-box" style="background:#fff"><div class="p-3" style="width:380px"><jsp:include page="../layout/cards/user/paymentSummary.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>결제 금액 요약 박스 · 주문/결제</b><code>layout/cards/user/paymentSummary.jsp<br>&nbsp;&nbsp;&lt;jsp:param name="title" value="최종 결제 금액"/&gt;<br>&nbsp;&nbsp;&lt;jsp:param name="buttonText" value="결제하기"/&gt;<br>&nbsp;&nbsp;&lt;jsp:param name="agree" value="true"/&gt;</code></div>
			<div class="g-box" style="background:#fff"><div class="p-3" style="width:380px"><jsp:include page="../layout/cards/user/paymentSummary.jsp"><jsp:param name="title" value="최종 결제 금액"/><jsp:param name="buttonText" value="결제하기"/><jsp:param name="agree" value="true"/></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>관리자 요약 박스 그룹</b><code>layout/cards/admin/summaryBoxes.jsp</code></div>
			<div class="g-box" style="background:#f5f5f5"><div class="p-3"><jsp:include page="../layout/cards/admin/summaryBoxes.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>관리자 검색 카드</b><code>layout/cards/admin/searchCard.jsp</code></div>
			<div class="g-box" style="background:#f5f5f5"><div class="p-3"><jsp:include page="../layout/cards/admin/searchCard.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>관리자 목록 카드</b><code>layout/cards/admin/listCard.jsp</code></div>
			<div class="g-box" style="background:#f5f5f5"><div class="p-3"><jsp:include page="../layout/cards/admin/listCard.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>관리자 기본 정보 카드 (상품 등록 · 수정)</b><code>layout/cards/admin/basicInfoCard.jsp</code></div>
			<div class="g-box" style="background:#f5f5f5"><div class="p-3"><jsp:include page="../layout/cards/admin/basicInfoCard.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>관리자 판매 정보 카드 (상품 등록 · 수정)</b><code>layout/cards/admin/saleInfoCard.jsp</code></div>
			<div class="g-box" style="background:#f5f5f5"><div class="p-3"><jsp:include page="../layout/cards/admin/saleInfoCard.jsp"></jsp:include></div></div>
		</article>
		<article class="g-item">
			<div class="g-head"><b>관리자 상품 이미지 카드 (상품 등록 · 수정)</b><code>layout/cards/admin/imageCard.jsp</code></div>
			<div class="g-box" style="background:#f5f5f5"><div class="p-3"><jsp:include page="../layout/cards/admin/imageCard.jsp"></jsp:include></div></div>
		</article>
	</section>
	<section id="modals" class="g-sec"><h2>modals</h2>
		<p class="g-lead">버튼을 누르면 모달이 열려요. 모달 안 회색 글자는 DB 값이 들어갈 자리 표시예요.</p>
		<div class="g-mgroup"><h3>공용</h3><div class="g-mbtns">
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#alertModal">상태창<small>layout/modals/common/alertModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#confirmModal">확인창<small>layout/modals/common/confirmModal.jsp</small></button>
		</div></div>
		<div class="g-mgroup"><h3>사용자</h3><div class="g-mbtns">
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#optionModal">옵션 변경<small>layout/modals/user/optionModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#payCompleteModal">결제 완료<small>layout/modals/user/payCompleteModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#reviewReportModal">리뷰 신고<small>layout/modals/user/reviewReportModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#reviewWriteModal">리뷰 작성 · 수정<small>layout/modals/user/reviewWriteModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#inquiryModal">상품 문의<small>layout/modals/user/inquiryModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#termsModal">이용약관<small>layout/modals/user/termsModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#passwordModal">비밀번호 변경<small>layout/modals/user/passwordModal.jsp</small></button>
		</div></div>
		<div class="g-mgroup"><h3>관리자</h3><div class="g-mbtns">
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#orderDetailModal">주문 상세<small>layout/modals/admin/orderDetailModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#memberDetailModal">회원 상세<small>layout/modals/admin/memberDetailModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#memberWithdrawModal">회원 탈퇴<small>layout/modals/admin/memberWithdrawModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#reviewDetailModal">리뷰 상세<small>layout/modals/admin/reviewDetailModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#reportProcessModal">신고 처리<small>layout/modals/admin/reportProcessModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#inquiryDetailModal">문의 상세<small>layout/modals/admin/inquiryDetailModal.jsp</small></button>
			<button type="button" class="btn btn-line" data-bs-toggle="modal" data-bs-target="#productEditModal">상품 수정<small>layout/modals/admin/productEditModal.jsp</small></button>
		</div></div>
	</section>
	</main>

	<!-- 모달 -->
	<jsp:include page="../layout/modals/common/alertModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/common/confirmModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/user/optionModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/user/payCompleteModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/user/reviewReportModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/user/reviewWriteModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/user/inquiryModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/user/termsModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/user/passwordModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/admin/orderDetailModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/admin/memberDetailModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/admin/memberWithdrawModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/admin/reviewDetailModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/admin/reportProcessModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/admin/inquiryDetailModal.jsp"></jsp:include>
	<jsp:include page="../layout/modals/admin/productEditModal.jsp"></jsp:include>

	<script type="text/javascript">
	// 확인용 페이지라 링크는 이동하지 않게 막음 (모달 · 펼치기 · 슬라이드 같은 버튼은 그대로 동작)
	document.querySelector("main").addEventListener("click", function(e){
		var a = e.target.closest("a[href]");
		if(a && !a.hasAttribute("data-bs-toggle")){ e.preventDefault(); }
	}, true);
	</script>
	<script src="https://getbootstrap.com/docs/5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>
</body>
</html>
