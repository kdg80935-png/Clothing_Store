<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<style type="text/css">
/* ===== 공통 ===== */
body {
	color: #222;
	font-size: 14px;
	font-family: "Pretendard", -apple-system, "Malgun Gothic", sans-serif;
}

a {
	color: inherit;
	text-decoration: none
}

.site-container {
	max-width: 1240px;
	margin: 0 auto;
	padding: 0 30px
}

/* ===== 위배너 (naviBar.jsp) ===== */
.site-header {
	border-bottom: 1px solid #eee;
	background: #fff
}

.site-header .site-container {
	height: 72px;
	display: flex;
	align-items: center;
	justify-content: space-between
}

.site-logo img {
	height: 32px;
	display: block
}

.site-menu .nav-link {
	color: #333;
	padding: 0 0 0 26px;
	font-size: 14px
}

.site-menu .nav-link:hover {
	color: #000;
	font-weight: 600
}

/* 지금 페이지 메뉴 : 진하게 + 밑줄 */
.site-menu .nav-link.active {
	color: #000;
	font-weight: 700;
	text-decoration: underline;
	text-decoration-thickness: 2px;
	text-underline-offset: 6px
}

/* ===== 검색창 + 메뉴 (searchBar.jsp) ===== */
.search-bar {
	max-width: 520px;
	margin: 10px auto 6px;
	position: relative
}

.search-bar .form-control {
	height: 42px;
	border: 0;
	border-radius: 999px;
	background: #f2f2f2;
	padding-left: 46px;
	font-size: 14px
}

.search-bar .form-control:focus {
	box-shadow: none;
	background: #ececec
}

.search-bar svg {
	position: absolute;
	left: 18px;
	top: 50%;
	transform: translateY(-50%);
	color: #666
}

.home-tabs {
	gap: 30px;
	border-bottom: 1px solid #eee
}

.home-tabs .nav-link {
	color: #666;
	font-size: 15px;
	padding: 10px 0 12px
}

.home-tabs .nav-link.active {
	color: #222;
	font-weight: 700;
	border-bottom: 2px solid #222
}

/* ===== 바디 ===== */
.site-body {
	min-height: 600px
}

/* ===== 푸터 (footer.jsp) ===== */
.site-footer {
	border-top: 1px solid #eee;
	padding-top: 30px;
	padding-bottom: 40px;
	color: #999;
	font-size: 12px
}

/* ===== 관리자 (adminSideBar.jsp) ===== */
.admin-layout {
	display: flex;
	min-height: 100vh;
	background: #f5f5f5
}

.admin-side {
	width: 220px;
	flex: none;
	background: #333;
	color: #ccc
}

.admin-side .side-logo {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 20px;
	color: #fff;
	font-size: 13px
}

.admin-side .side-logo img {
	height: 22px
}

.admin-side .side-group {
	padding: 8px 0;
	border-top: 1px solid #484848
}

.admin-side .side-title {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 8px 20px;
	color: #fff;
	font-weight: 700
}


.admin-side .side-title.active {
	background: #555
}

.admin-side .side-sub {
	display: block;
	padding: 5px 20px 5px 42px;
	font-size: 13px;
	color: #aaa
}

.admin-side .side-sub:hover {
	color: #fff
}

/* 지금 페이지 메뉴 : 회색 바탕 + 진한 글자 */
.admin-side .side-sub.active {
	background: #555;
	color: #fff;
	font-weight: 700
}

.admin-body {
	flex: 1;
	padding: 28px 32px
}

/* ===== 공통 버튼 / 입력 (부트스트랩 모양 덮어쓰기) ===== */
.btn {
	border-radius: 6px;
	font-size: 14px;
	font-weight: 600
}

.btn-dark {
	background: #222;
	border-color: #222
}

.btn-line {
	background: #fff;
	border: 1px solid #ddd;
	color: #222
}

.btn-line:hover {
	border-color: #222
}

.btn-xs {
	padding: 4px 10px;
	font-size: 12px;
	font-weight: 500;
	border-radius: 4px
}

.btn-pill {
	border: 1px solid #ddd;
	background: #fff;
	border-radius: 999px;
	padding: 5px 14px;
	font-size: 13px;
	color: #666
}

.btn-pill {
	cursor: pointer;
	margin: 0
}

.btn-pill.active, .btn-check:checked + .btn-pill {
	background: #222;
	border-color: #222;
	color: #fff;
	font-weight: 600
}

.form-control, .form-select {
	border-color: #ddd;
	font-size: 14px
}

.form-control:focus, .form-select:focus {
	border-color: #222;
	box-shadow: none
}

.form-check-input:checked {
	background-color: #222;
	border-color: #222
}

.thumb {
	background: #f2f2f2;
	border-radius: 4px;
	overflow: hidden;
	flex: none
}

.thumb img {
	width: 100%;
	height: 100%;
	object-fit: cover
}

.text-gray {
	color: #999
}

.badge-gray {
	display: inline-block;
	padding: 2px 8px;
	border-radius: 999px;
	font-size: 11px;
	background: #eee;
	color: #666
}

/* ===== 검색창 펼침 (searchBar.jsp) : 입력창 누르면 보임 (CSS 만) ===== */
.search-area {
	position: relative
}

.search-area .search-bar {
	position: relative;
	z-index: 1032
}

.search-panel {
	display: none;
	position: absolute;
	left: 0;
	right: 0;
	top: 58px;
	z-index: 1032;
	background: #fff;
	padding: 24px 30px 30px;
	box-shadow: 0 12px 20px rgba(0, 0, 0, .06)
}

.search-dim {
	display: none;
	position: fixed;
	inset: 0;
	z-index: 1031;
	background: rgba(0, 0, 0, .45)
}

.search-area:focus-within .search-panel, .search-area:focus-within .search-dim {
	display: block
}

.search-panel h6 {
	font-size: 15px;
	font-weight: 700
}

.recent-word {
	border: 1px solid #ddd;
	border-radius: 999px;
	padding: 4px 12px;
	font-size: 13px;
	background: #fff
}

/* ===== Carousel (myCarousel.jsp) ===== */
.main-banner {
	border-radius: 8px;
	overflow: hidden
}

.main-banner {
	background: #f2f2f2
}

.main-banner .carousel-item img {
	width: 100%;
	height: 420px;
	object-fit: cover
}

.main-banner .banner-btn {
	width: 44px;
	height: 44px;
	top: 50%;
	transform: translateY(-50%);
	bottom: auto;
	margin: 0 16px;
	border-radius: 50%;
	background: rgba(255, 255, 255, .9);
	border: 1px solid #ddd;
	opacity: 1;
	color: #222;
	font-size: 20px
}

/* ===== 상품 카드 (cards/productCard.jsp) ===== */
.product-grid {
	display: grid;
	grid-template-columns: repeat(6, minmax(0, 1fr));
	gap: 28px 16px
}

.product-card {
	display: block;
	position: relative
}

.product-card .thumb {
	aspect-ratio: 1/1;
	position: relative
}

.product-card .heart {
	position: absolute;
	right: 8px;
	bottom: 6px;
	font-size: 20px;
	color: #222;
	line-height: 1
}

.product-card .brand {
	font-size: 13px;
	font-weight: 700;
	margin-top: 10px
}

.product-card .name {
	font-size: 13px;
	color: #666;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis
}

.product-card .price {
	font-size: 15px;
	font-weight: 800;
	margin-top: 4px
}

.product-card .rate {
	color: #cc4b4b;
	margin-right: 6px
}

.product-card .meta {
	font-size: 11px;
	color: #999;
	margin-top: 3px
}

/* ===== 마이페이지 상단 / 주문 상태 요약 ===== */
.mypage-top {
	margin: 32px 0 20px
}

.mypage-top .back {
	font-size: 13px;
	color: #999
}

.mypage-top h2 {
	font-size: 24px;
	font-weight: 700;
	margin: 6px 0 0
}

.order-summary {
	display: grid;
	grid-template-columns: repeat(5, minmax(0, 1fr));
	border: 1px solid #ddd;
	border-radius: 8px;
	padding: 18px 0;
	text-align: center
}

.order-summary > div + div {
	border-left: 1px solid #eee
}

.order-summary .label {
	font-size: 13px;
	color: #666
}

.order-summary .count {
	font-size: 22px;
	font-weight: 800;
	margin-top: 4px
}

/* ===== 장바구니 상품 행 / 결제 금액 요약 박스 ===== */
.cart-row {
	display: flex;
	gap: 16px;
	padding: 18px 0;
	border-bottom: 1px solid #eee;
	position: relative
}

.cart-row .thumb {
	width: 96px;
	height: 96px
}

.cart-row .info {
	flex: 1
}

.cart-row .opt {
	color: #999;
	font-size: 12px;
	margin: 6px 0;
	display: flex;
	align-items: center;
	gap: 8px
}

.cart-row .price {
	font-size: 16px;
	font-weight: 800;
	align-self: center
}

.cart-row .del {
	position: absolute;
	right: 0;
	top: 12px;
	border: 0;
	background: none;
	color: #999;
	font-size: 20px;
	line-height: 1
}

.qty {
	display: inline-flex;
	border: 1px solid #ddd;
	border-radius: 4px;
	overflow: hidden
}

.qty button {
	width: 26px;
	height: 26px;
	border: 0;
	background: #fff
}

.qty input {
	width: 34px;
	height: 26px;
	border: 0;
	border-left: 1px solid #ddd;
	border-right: 1px solid #ddd;
	text-align: center;
	font-size: 13px
}

.pay-summary {
	border: 1px solid #ddd;
	border-radius: 8px;
	padding: 20px
}

.pay-summary h5 {
	font-size: 17px;
	font-weight: 700;
	margin-bottom: 16px
}

.pay-summary .row2 {
	display: flex;
	justify-content: space-between;
	font-size: 13px;
	color: #666;
	margin-bottom: 8px
}

.pay-summary .total {
	display: flex;
	justify-content: space-between;
	align-items: baseline;
	border-top: 1px solid #eee;
	padding-top: 14px;
	margin: 14px 0 16px
}

.pay-summary .total strong {
	font-size: 24px;
	font-weight: 800
}

/* ===== 리뷰 형식 / 문의 형식 ===== */
.review-item {
	display: flex;
	gap: 16px;
	padding: 20px 0;
	border-bottom: 1px solid #eee
}

.review-item .avatar {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	overflow: hidden;
	border: 1px solid #ddd;
	flex: none
}

.stars {
	letter-spacing: 1px;
	font-size: 13px
}

.stars .off {
	color: #d5d5d5
}

.star-rate {
	display: inline-flex;
	flex-direction: row-reverse
}

.star-rate input {
	display: none
}

.star-rate label {
	font-size: 28px;
	line-height: 1;
	color: #ddd;
	cursor: pointer;
	padding: 0 1px
}

/* 누른 별 + 왼쪽 별 채우기 (row-reverse 라서 ~ 가 왼쪽) */
.star-rate input:checked ~ label, .star-rate label:hover, .star-rate label:hover ~ label {
	color: #222
}

.inquiry-item {
	border-bottom: 1px solid #eee
}

.inquiry-item .head {
	display: block;
	padding: 14px 0
}

.inquiry-item .detail {
	background: #f5f5f5;
	border-radius: 6px;
	padding: 16px 18px;
	margin-bottom: 14px;
	font-size: 13px
}

.inquiry-item .answer {
	border-top: 1px solid #ddd;
	margin-top: 12px;
	padding-top: 12px
}

/* ===== 페이지 번호 (pagination.jsp) ===== */
.page-nums {
	display: flex;
	justify-content: center;
	gap: 4px;
	margin: 30px 0
}

.page-nums a {
	min-width: 32px;
	height: 32px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	border-radius: 4px;
	font-size: 13px;
	color: #666
}

.page-nums a.on {
	background: #222;
	color: #fff;
	font-weight: 700
}

/* ===== 주문내역 카드 / 리뷰내역 카드 ===== */
.order-card {
	border: 1px solid #ddd;
	border-radius: 8px;
	margin-bottom: 14px
}

.order-card .head {
	display: flex;
	justify-content: space-between;
	padding: 12px 18px;
	border-bottom: 1px solid #eee;
	font-weight: 700
}

.order-card .body {
	position: relative;
	display: flex;
	gap: 16px;
	align-items: center;
	padding: 16px 18px
}

.order-card .thumb, .history-card .thumb {
	width: 72px;
	height: 72px
}

.order-card .status {
	position: absolute;
	left: 50%;
	transform: translateX(-50%);
	font-weight: 700
}

.order-card .btns {
	display: flex;
	flex-direction: column;
	gap: 6px;
	width: 110px
}

.history-card {
	display: flex;
	gap: 16px;
	align-items: center;
	border: 1px solid #ddd;
	border-radius: 8px;
	padding: 14px 18px;
	margin-bottom: 12px
}

/* ===== 모달 (modals/) ===== */
.modal-content {
	border: 0;
	border-radius: 10px
}

.modal-header {
	border-bottom: 0;
	padding: 22px 24px 8px
}

.modal-title {
	font-size: 17px;
	font-weight: 700
}

.modal-body {
	padding: 12px 24px
}

.modal-footer {
	border-top: 0;
	padding: 12px 24px 24px;
	gap: 8px;
	flex-wrap: nowrap
}

.modal-footer > .btn {
	flex: 1;
	margin: 0;
	padding: 11px
}

.modal-msg {
	text-align: center;
	padding: 10px 0 4px
}

.modal-msg h5 {
	font-size: 17px;
	font-weight: 700
}

.modal-msg p {
	color: #999;
	font-size: 13px;
	margin: 0
}

.modal-product {
	display: flex;
	gap: 12px;
	align-items: center;
	margin-bottom: 18px
}

.modal-product .thumb {
	width: 56px;
	height: 56px
}

.size-buttons {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 8px
}

.size-buttons label {
	border: 1px solid #ddd;
	border-radius: 4px;
	text-align: center;
	padding: 7px 0;
	font-size: 13px;
	cursor: pointer
}

/* 고른 사이즈 */
.size-buttons .btn-check:checked + label {
	border: 2px solid #222;
	font-weight: 700;
	padding: 6px 0
}

/* 재고 없는 사이즈 : 못 누름 */
.size-buttons .btn-check:disabled + label {
	color: #ccc;
	background: #fafafa;
	text-decoration: line-through;
	cursor: not-allowed
}

.addr-box {
	border: 1px solid #ddd;
	border-radius: 8px;
	padding: 12px 14px;
	margin-bottom: 8px;
	font-size: 13px
}

.addr-box.on {
	border: 2px solid #222;
	padding: 11px 13px
}

.upload-slot {
	width: 72px;
	height: 72px;
	border: 1px dashed #ccc;
	border-radius: 6px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	color: #999;
	font-size: 22px;
	cursor: pointer
}

.terms-box {
	border: 1px solid #ddd;
	border-radius: 6px;
	padding: 14px 16px;
	height: 240px;
	overflow-y: auto;
	font-size: 13px;
	color: #666
}

.gray-box {
	background: #f5f5f5;
	border-radius: 8px;
	padding: 14px 16px;
	font-size: 13px
}

/* ===== 관리자 카드 (cards/admin/) ===== */
.adm-card {
	background: #fff;
	border: 1px solid #e6e6e6;
	border-radius: 8px;
	padding: 20px 22px;
	margin-bottom: 16px
}

.adm-card h5 {
	font-size: 15px;
	font-weight: 700;
	margin-bottom: 14px
}

.adm-form th {
	width: 130px;
	font-weight: 600;
	font-size: 13px;
	padding: 8px 0;
	vertical-align: middle
}

.adm-form td {
	padding: 6px 0;
	font-size: 13px
}

.period-btn {
	border: 1px solid #ddd;
	background: #fff;
	font-size: 12px;
	padding: 4px 10px;
	border-radius: 4px
}

.period-btn {
	cursor: pointer;
	margin: 0
}

.period-btn.active, .btn-check:checked + .period-btn {
	background: #222;
	color: #fff;
	border-color: #222
}

.search-buttons {
	display: flex;
	justify-content: center;
	gap: 8px;
	margin-top: 16px
}

.search-buttons .btn {
	min-width: 90px;
	padding: 7px 16px;
	font-size: 13px
}

.adm-table {
	width: 100%;
	font-size: 13px;
	text-align: center
}

.adm-table th {
	background: #f7f7f9;
	border-top: 1px solid #ddd;
	border-bottom: 1px solid #ddd;
	padding: 10px 8px;
	font-weight: 600
}

.adm-table td {
	border-bottom: 1px solid #eee;
	padding: 10px 8px;
	vertical-align: middle
}

.adm-table .thumb {
	width: 44px;
	height: 44px;
	display: inline-block
}

.summary-boxes {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 14px;
	margin-bottom: 16px
}

.summary-boxes > div {
	background: #fff;
	border: 1px solid #e6e6e6;
	border-radius: 8px;
	padding: 16px 18px
}

.summary-boxes .label {
	font-size: 12px;
	color: #666
}

.summary-boxes .value {
	font-size: 24px;
	font-weight: 800;
	margin: 4px 0 2px
}

.summary-boxes .sub {
	font-size: 11px;
	color: #999
}

.option-table th, .option-table td {
	border: 1px solid #eee;
	padding: 6px 8px;
	text-align: center
}

.option-table th {
	background: #f7f7f9
}

.detail-table {
	width: 100%;
	font-size: 13px;
	margin-bottom: 14px
}

.detail-table th {
	width: 110px;
	background: #f7f7f9;
	font-weight: 600;
	padding: 8px 12px;
	border: 1px solid #eee
}

.detail-table td {
	padding: 8px 12px;
	border: 1px solid #eee
}

.sub-title {
	font-size: 14px;
	font-weight: 700;
	margin: 16px 0 8px
}

/* ===== 상품 등록 · 수정 카드 (cards/admin/basicInfoCard · saleInfoCard · imageCard) ===== */
.pd-card {
	background: #fff;
	border: 1px solid #ddd;
	border-radius: 8px;
	margin-bottom: 16px;
	overflow: hidden
}

.pd-title {
	font-size: 18px;
	font-weight: 700;
	margin: 0;
	padding: 14px 20px;
	border-bottom: 1px solid #ddd
}

.pd-form {
	width: 100%;
	font-size: 13px
}

.pd-form th {
	width: 150px;
	background: #f7f7f7;
	font-weight: 600;
	padding: 12px 20px;
	vertical-align: top;
	border-bottom: 1px solid #eee
}

.pd-form td {
	padding: 9px 16px;
	border-bottom: 1px solid #eee
}

.pd-form tr:last-child th, .pd-form tr:last-child td {
	border-bottom: 0
}

.opt-chip {
	display: inline-block;
	background: #eee;
	border-radius: 999px;
	padding: 4px 14px;
	font-size: 12px;
	color: #555
}

.editor-box {
	border: 1px solid #ccc;
	max-width: 620px
}

.editor-bar {
	height: 22px;
	background: #eee;
	border-bottom: 1px solid #ccc
}

.editor-box textarea {
	width: 100%;
	border: 0;
	outline: 0;
	padding: 8px 10px;
	font-size: 13px;
	resize: vertical
}

.pd-slot {
	width: 72px;
	height: 72px;
	border-width: 2px
}

.detail-slot {
	width: 100%;
	max-width: 520px;
	height: 120px;
	border-width: 2px;
	flex-direction: column;
	gap: 4px;
	font-size: 14px;
	color: #666
}

.detail-slot span {
	font-size: 12px;
	color: #aaa
}

/* ===== 관리자 모달 (UI 설계서 모양 : 주문 · 리뷰 · 신고 · 문의 상세) ===== */
.ui-modal .modal-header {
	border-bottom: 1px solid #ddd;
	padding: 16px 22px
}

.ui-modal .modal-title {
	font-size: 20px
}

.ui-modal .modal-body {
	padding: 16px 22px
}

.ui-modal .modal-footer {
	border-top: 1px solid #ddd;
	justify-content: space-between;
	padding: 14px 22px
}

.ui-modal .modal-footer .btn {
	flex: none;
	padding: 7px 20px;
	font-size: 13px
}

.ui-modal-wide-btn .modal-footer {
	border-top: 0;
	padding-top: 6px
}

.ui-modal-wide-btn .modal-footer > .btn {
	flex: 1;
	padding: 11px
}

.sec-title {
	font-size: 16px;
	font-weight: 700;
	margin: 18px 0 8px
}

.info-box {
	display: flex;
	gap: 12px;
	align-items: center;
	border: 1px solid #ddd;
	border-radius: 6px;
	padding: 10px 14px
}

.text-box {
	border: 1px solid #ccc;
	border-radius: 4px;
	padding: 10px 12px;
	min-height: 64px;
	font-size: 13px;
	white-space: pre-line
}

.btn-red-line {
	background: #fff;
	border: 1px solid #c96b6b;
	color: #b94040
}

.btn-red-line:hover {
	background: #fdf2f2;
	color: #b94040;
	border-color: #b94040
}

.badge-red {
	display: inline-block;
	padding: 1px 8px;
	border-radius: 3px;
	font-size: 11px;
	font-weight: 600;
	background: #fbeaea;
	color: #c0392b;
	vertical-align: middle
}

.badge-dark {
	display: inline-block;
	padding: 2px 8px;
	border-radius: 3px;
	font-size: 11px;
	font-weight: 600;
	background: #222;
	color: #fff
}
/* 카테고리 메뉴 (왼쪽 offcanvas) : 검색창(z-index 1031~1032) 보다 위 */
.cat-btn {
	border: 0;
	background: none;
	padding: 4px;
	color: #222;
	display: flex
}

.cat-menu.offcanvas-start {
	width: 560px;
	max-width: 100%
}

.cat-menu .offcanvas-header {
	border-bottom: 1px solid #eee
}

.cat-menu .offcanvas-title {
	font-weight: 700
}

.cat-menu .offcanvas-body {
	display: flex;
	gap: 24px;
	padding: 0 24px 0 0
}

.cat-groups {
	width: 120px;
	flex: none;
	border-right: 1px solid #eee;
	padding-top: 12px
}

.cat-groups .nav-link {
	text-align: left;
	color: #888;
	padding: 10px 20px;
	border-radius: 0
}

.cat-groups .nav-link.active {
	color: #111;
	font-weight: 700;
	background: #f5f5f5
}

.cat-menu .tab-content {
	padding-top: 20px
}

.cat-items {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 20px 16px
}

.cat-item {
	text-align: center;
	font-size: 13px;
	color: #333
}

.cat-item .thumb {
	aspect-ratio: 1;
	margin-bottom: 6px
}

.cat-foot {
	display: flex;
	border-top: 1px solid #eee
}

.cat-foot a {
	flex: 1;
	text-align: center;
	padding: 16px 0;
	font-size: 13px;
	color: #888
}
</style>
