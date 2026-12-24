# Clothing_Store
 
**입고 (clothing_store_prj)**
 
<br>

## 1. 폴더 구조
 
경로 : `src/main/webapp`

> `pages/preview.jsp` : fragments / cards / modals 확인용
 
<br>
 
| 폴더 | 설명 | 예시 |
|---|---|---|
| **layout** | 여러 화면에서 같이 쓰는 조각 | 헤더, 카드, 모달 … |
| &nbsp;&nbsp;└ `fragments` | 화면의 큰 틀 | 위배너(헤더), 검색창, 푸터, 관리자 사이드메뉴, 페이지 번호 |
| &nbsp;&nbsp;└ `cards` | 반복해서 나오는 상자 | 상품 카드, 주문내역 카드, 관리자 검색 · 목록 카드 |
| &nbsp;&nbsp;└ `modals` | 버튼 누르면 뜨는 창 | 확인창, 옵션 변경, 리뷰 작성, 주문 상세 |
| &nbsp;&nbsp;└ `common/images` | 그림 | 로고, 배너, 상품 사진 |
| **pages** | 실제 화면 | 지금은 헤더 · 푸터만 있고 가운데 내용은 비어 있음 |
 
각각 `user`(사용자), `admin`(관리자), `common`(같이 씀) 폴더로 구성.
 
```
src/main/webapp
├─ layout
│  ├─ fragments   (common / user / admin)
│  ├─ cards       (user / admin)
│  ├─ modals      (common / user / admin)
│  └─ common/images
└─ pages
   ├─ user
   ├─ admin
   └─ preview.jsp
```
 
<br>
 
## 2. 화면 목록
 
### pages/user (사용자 14개)
 
| 화면 | 파일 |
|---|---|
| 홈 | `main.jsp` |
| 전체상품 | `productList.jsp` |
| 상품 상세 | `productDetail.jsp` |
| 관심상품 | `wishList.jsp` |
| 장바구니 | `cart.jsp` |
| 주문 · 결제 | `order.jsp` |
| 마이페이지 | `mypage.jsp` · `mypageOrder.jsp`(주문내역) · `mypageReview.jsp`(리뷰내역) · `mypageInquiry.jsp`(문의내역) · `mypageProfile.jsp`(회원정보 수정) |
| 로그인 · 회원가입 · 찾기 | `login.jsp` · `join.jsp` · `findAccount.jsp` |
 
### pages/admin (관리자 10개)
 
| 화면 | 파일 |
|---|---|
| 로그인 | `login.jsp` (아직 빈 페이지) |
| 대시보드 | `dashboard.jsp` |
| 상품 | `productList.jsp`(목록 + 수정 창) · `productAdd.jsp`(등록) |
| 주문 · 회원 · 리뷰 · 신고 · 문의 · 정산 | `orderList.jsp` · `memberList.jsp` · `reviewList.jsp` · `reportList.jsp` · `inquiryList.jsp` · `settlementList.jsp` |
 
주소 예시 : `http://localhost:포트/clothing_store_prj/pages/user/main.jsp`
 
<br>
 
## 3. 조각 가져다 쓰는 법
 
페이지에서 `jsp:include` 로 조각을 불러오기 → `jsp:param` 으로 데이터 넘기기. 안 넘기면 회색 "기본값".
 
```jsp
<jsp:include page="../../layout/cards/user/productCard.jsp">
  <jsp:param name="img" value="shoes/shoes01.png"/>
  <jsp:param name="brand" value="킨치"/>
  <jsp:param name="name" value="BILLE 877"/>
  <jsp:param name="price" value="208,080원"/>
</jsp:include>
```
 
여러 개는 `|` 로 이어주기 → 예) `전체|상의|하의|신발`
 
### 모달 쓰는 법
 
1. 페이지 맨 아래에 모달을 include
2. 버튼에 `data-bs-toggle="modal" data-bs-target="#모달id"` 를 붙여야 열린다.
 
```jsp
<button type="button" data-bs-toggle="modal" data-bs-target="#optionModal">옵션 변경</button>
 
<jsp:include page="../../layout/modals/user/optionModal.jsp"></jsp:include>
```
 
<br>
 
## 4. 알아 두면 좋은 것
 
**★ / ☆ 표시** (각 파일 주석에 있음)
 
| 표시 | 뜻 |
|---|---|
| ★ | 나중에 **DB 값**이 들어갈 칸 (상품명, 가격, 날짜 …). `data-field="이름"` |
| ☆ | 어느 화면이든 **똑같은 글자** (버튼 이름, 안내 문구) |
 
- **전체상품 탭**(상의 · 하의 · 신발)을 누르면 주소가 `productList.jsp?cat=하의` → 하의만 보여주는 건 백엔드에서 이 `cat` 값을 사용
- **주소 · 배송지 변경**은 카카오 우편번호 API로. (모달 없음, 기능 단계에서 연결)
