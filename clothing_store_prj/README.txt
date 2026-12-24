shop_prj : UI 설계 단계 기초 파일 (백엔드 없음, 화면 껍데기만)

[가져오기]
Eclipse > File > Import > General > Existing Projects into Workspace > Select archive file (zip 선택)
> 프로젝트 우클릭 > Maven > Update Project
> JSP 빨간 X (HttpServlet was not found) : Properties > Targeted Runtimes > Tomcat 9 체크
  또는 Java Build Path > Libraries > Add Library > Server Runtime > Tomcat 9 → 그다음 우클릭 > Validate

[폴더 구조] src/main/webapp
  layout/                공통 레이아웃 (화면들이 include 해서 씀)
    fragments/ common/   externalLink · commonDesign · pagination (사용자 · 관리자 공용)
               user/     naviBar · categoryMenu · searchBar · myCarousel · categoryButtons · mypageTop · orderSummary
                         cartRow · reviewItem · inquiryItem · footer
               admin/    sideBar · searchButtons
    cards/     user/     productCard · orderCard · reviewHistoryCard · paymentSummary
               admin/    searchCard · listCard · summaryBoxes · basicInfoCard · saleInfoCard · imageCard
    modals/    common/   alertModal (상태창) · confirmModal (확인창)
               user/     optionModal · payCompleteModal · reviewReportModal · reviewWriteModal · inquiryModal · termsModal
               admin/    orderDetailModal · memberDetailModal · memberWithdrawModal · reviewDetailModal
                         reportProcessModal · inquiryDetailModal · productEditModal (상품 수정)
    common/images/       로고, 배너, 사진 없음, 상품 사진
  pages/                 실제 화면 (지금은 전부 바디가 빈 상태)
    user/                사용자 화면 14개
    admin/               관리자 화면 10개
  include 경로 (pages/user, pages/admin 안 파일 기준) : ../../layout/fragments/user/naviBar.jsp
  ※ pages/user 안에 폴더를 더 만들면 ../../../layout/... 처럼 ../ 하나 더

[페이지 목록]  주소 : http://localhost:포트/shop_prj/pages/user/main.jsp
헤더 1 (위배너 + 검색창 + 탭)     user/main.jsp (홈, 탭 홈|전체상품) · productList.jsp (전체 상품, 탭 전체|상의|하의|신발)
헤더 2 (위배너)                   user/productDetail.jsp (상품 상세) · wishList.jsp (관심상품) · cart.jsp (장바구니) · order.jsp (주문 · 결제)
                                 user/mypage.jsp · mypageOrder.jsp (주문내역) · mypageReview.jsp (리뷰내역)
                                 user/mypageInquiry.jsp (문의내역) · mypageProfile.jsp (회원정보 수정)
헤더 3 (위배너 메뉴 숨김)          user/login.jsp · join.jsp (회원가입) · findAccount.jsp (아이디 · 비밀번호 찾기)
관리자 (사이드메뉴)               admin/dashboard.jsp · productList.jsp (+ 상품 수정 모달) · productAdd.jsp
                                 admin/orderList.jsp · memberList.jsp · reviewList.jsp · reportList.jsp
                                 admin/inquiryList.jsp · settlementList.jsp
관리자 로그인 (빈 페이지)          admin/login.jsp  ← 사이드메뉴 없음, 따로 디자인
확인용                            pages/preview.jsp  ← fragments · cards · modals 를 한 페이지에서 보기 (모달은 버튼으로 열기, 제출 전에 지워도 됨)
                                 주소 : http://localhost:포트/shop_prj/pages/preview.jsp
링크 연결 : 위배너 메뉴 · 로고, 탭(홈 · 전체상품 · 전체), 관리자 사이드메뉴 → 각 페이지로 이동
지금 페이지 표시 : 위배너 메뉴 · 탭 = 진하게 + 밑줄 (menu / tab param) / 관리자 사이드메뉴 = 회색 바탕 + 진하게 (menu param)

[재사용 방법]  ★ 각 파일 맨 위 주석에 "바꿀 수 있는 값" 과 예시가 있음
include 할 때 jsp:param 으로 글자 · 사진 · 열 · 행 · 항목을 넘기면 내 화면에 맞게 바뀜
아무것도 안 넘기면 자리 표시 글자가 나옴

  <jsp:include page="../../layout/cards/user/productCard.jsp">
    <jsp:param name="img" value="shoes/shoes01.png"/>
    <jsp:param name="brand" value="킨치"/>
    <jsp:param name="name" value="BILLE 877 (a)"/>
    <jsp:param name="price" value="208,080원"/>
  </jsp:include>

여러 개를 넘기는 값은 | 로 구분 (예 : items = 전체|상의|하의|신발)
JSTL(c:forTokens) 사용 → pom.xml 에 jstl 1.2 한 개 추가해 둠

[★ 정보 / ☆ 고정 구분]  각 파일 맨 위 주석 맨 아래에 적혀 있음
★ 정보 : DB 값이 들어갈 칸 (상품명, 가격, 날짜, 내용, 상태 …) → data-field="이름" 표시
         지금은 자리 표시 글자 / param, 백엔드 단계에서 DB 값으로 바뀜
☆ 고정 : 항목 이름, 버튼 글자, 안내 문구 → 모든 화면 같음, 바꾸려면 파일에서 직접

[fragments · cards · modals 바꿀 수 있는 값]  자세한 건 각 파일 맨 위 주석
fragments/user   naviBar (hideMenu, login, menu, category) · categoryMenu (groups, 왼쪽 카테고리 메뉴) · searchBar (tabs, tab, recent)
                 myCarousel (banners, width, height, fit, id) · categoryButtons (items, active) · mypageTop (title, back) · orderSummary (labels, count)
                 cartRow (img, brand, name, option, qty, price, readonly) · reviewItem (star, date, option, content)
                 inquiryItem (no, category, type, title, status, date, content, answer, answerDate, secret)
fragments/common pagination (pages, current)
fragments/admin  sideBar (menu, name)
cards/user       productCard (img, brand, name, rate, price, wish, review, heart)
                 orderCard (date, img, brand, name, option, qty, price, status, hideButtons)
                 reviewHistoryCard (img, name, date, content, hideButtons)
                 paymentSummary (title, productPrice, deliveryFee, totalPrice, buttonText, agree)
cards/admin      searchCard (periodLabel, category=true, radio1Label/Items, radio2Label/Items, keywordItems / none = 줄 숨김)
                 listCard (title, total, headers, row1~row10, check / 칸 : img: badge: btn: -)
                 summaryBoxes (label1~4, value1~4, sub1~4)
                 basicInfoCard · saleInfoCard · imageCard (상품 등록 · 수정 공용, UI 설계서 모양)
modals/common    alertModal · confirmModal (id, title, msg, button / okText, cancelText)
modals/user      ★ optionModal · reviewReportModal · reviewWriteModal (mode=edit) · inquiryModal (mode=edit, category=기타)
                 ☆ payCompleteModal · termsModal
modals/admin     ★ 전부 (주문 · 신고 · 문의 상세 = UI 설계서 모양, 리뷰 상세 = 윗부분 설계서 모양)
※ 주소 · 배송지 변경 = 카카오(다음) 우편번호 API 창 (모달 없음, 기능 단계에서 연결 · 배송지는 1개)

[이미지]
layout/common/images/logo.svg, logo_white.svg  로고 (진짜 로고 나오면 파일만 교체)
layout/common/images/banner1~3.jpg             메인 배너 (임시)
layout/common/images/default_profile.svg       리뷰 기본 프로필
layout/common/images/no_image.svg              사진 없음 (정보 모달 기본 화면)
layout/common/images/product/  상의 top / 하의 bottom / 신발 shoes / 액세서리 acc 각 6장 (기본 화면엔 안 나옴, img param 으로 쓰거나 DB 상품 이미지로)
                        상품 정보는 상품이미지_정보.txt

[한글 param 깨짐 (???)]
모든 페이지 맨 위에 request.setCharacterEncoding("UTF-8"); 이 들어가 있음.
새 페이지를 만들 때도 page 지시자 바로 아래에 꼭 넣기 (include 보다 먼저).
없으면 <jsp:param value="장바구니"/> 같은 한글 값이 ??? 로 나오고, 지금 페이지 강조도 안 됨.

[링크 자리]
아직 갈 곳이 없는 링크는 href="javascript:void(0)" (href="#" 은 누르면 맨 위로 튐).
푸터 '위로' 만 일부러 href="#".
