코드 리뷰

파일: 02_login.jsp, LoginProc.jsp, LoginDAO.class, addrlist.css
주제: JSP useBean과 DAO를 이용한 로그인 검증
날짜: 2026-01-26
핵심 개념

HTML 폼으로 받은 아이디/비밀번호를 LoginDAO 객체에 매핑하고, checkUser() 메서드로 검증하는 구조입니다. DAO(Data Access Object) 패턴을 사용했지만 실제 DB 연결 없이 하드코딩된 값으로 검증합니다.
주석 검토
1. "<!-- class:LoginDAO id=login scope=page -> request -->"

    판단: 보완 필요

    설명: useBean의 속성을 표기한 것은 맞지만, "scope=page -> request"는 현재 코드에서 scope가 page로만 설정되어 있습니다. 화살표(->)는 "나중에 request로 바꿀 예정"이라는 의도로 보이는데, 두 scope의 차이를 명확히 이해해야 합니다. page scope는 현재 JSP 페이지 내에서만 유효하고, request scope는 forward/include로 이동해도 유지됩니다. 로그인 성공 후 다른 페이지로 이동할 예정이라면 request나 session scope가 필요합니다.

    관련 코드: <jsp:useBean scope="page">

2. "<!-- 애플리케이션 영역은 서버 세션 영역은 브라우저 -->"

    판단: 오개념

    설명: "브라우저 바꾸면 세션 끊긴다"는 현상은 맞지만, "세션이 브라우저에 저장된다"는 오해를 유발할 수 있습니다. 실제로는 둘 다 서버에 저장되며, 브라우저는 세션 ID만 쿠키로 가지고 있습니다.

        올바른 이해: application은 서버 전체 공유, session은 브라우저(사용자)별 독립

        저장 위치: 둘 다 서버 메모리

        브라우저와의 관계: 브라우저는 세션 ID(JSESSIONID)만 쿠키로 보관. 실제 세션 데이터(로그인 정보 등)는 서버에 있음

        실무 오류 사례: "세션은 브라우저에 있으니 안전하다"고 오해하면, 서버 메모리 관리를 소홀히 하거나, 세션에 과도한 데이터를 저장해 서버 부하를 유발할 수 있습니다.

    관련 코드: JSP scope 개념 전반

3. "//DAO랑 DTO가 뭐가 다른 거지?"

    판단: 질문

    설명:

        DTO (Data Transfer Object): 데이터만 담는 바구니. getter/setter만 있고 로직 없음. 예: MemberDTO (id, pass, email 등)

        DAO (Data Access Object): 데이터베이스 작업을 하는 객체. 조회/저장/수정/삭제 메서드 포함. 예: LoginDAO의 checkUser()

        비유: DTO는 택배 상자, DAO는 택배 기사

        현재 LoginDAO는 이름은 DAO이지만 실제로는 검증 로직만 있어서 순수한 DAO 패턴은 아닙니다. 실무에서는 DB 연결 코드(JDBC, MyBatis 등)가 들어갑니다.

    관련 코드: LoginDAO 클래스

주석 없는 핵심 구간

    final 상수로 하드코딩된 계정: _userid, _password는 실습용으로는 괜찮지만 실무에서는 반드시 DB에서 조회해야 합니다. 현재는 단 한 명의 계정만 로그인 가능한 구조입니다.
    검색어: "JDBC PreparedStatement SELECT 예제"

    isEmpty() 검증: null 체크가 없습니다. 폼에서 아무것도 입력 안 하고 제출하면 NullPointerException 발생 가능합니다. userid == null || userid.isEmpty() 형태로 검증해야 합니다.
    검색어: "Java null check before isEmpty"

    로그인 성공 후 처리 부족: 로그인 성공 시 session에 사용자 정보를 저장하지 않아서 다른 페이지로 이동하면 로그인 상태가 사라집니다. session.setAttribute("userid", userid) 같은 처리가 필요합니다.
    검색어: "JSP session setAttribute login"

    비밀번호 평문 출력: <jsp:getProperty name="login" property="password" />로 비밀번호를 화면에 그대로 출력하는 것은 보안상 위험합니다. 실무에서는 절대 금지됩니다.
    검색어: "password security best practices"

용어 정리

    DAO (Data Access Object): 데이터베이스 접근 로직을 캡슐화한 객체. CRUD(Create, Read, Update, Delete) 작업 담당
    └ 어원/맥락: 비즈니스 로직과 DB 로직을 분리하기 위한 디자인 패턴

    scope: JSP에서 객체가 유지되는 범위. page(현재 페이지) < request(요청 동안) < session(브라우저 세션) < application(서버 전체) 순으로 범위가 넓어짐
    └ 어원/맥락: 객체의 생명주기(lifecycle) 관리를 위한 개념

    checkUser(): 사용자 인증(Authentication) 메서드. 입력된 정보가 유효한지 검증
    └ 어원/맥락: 실무에서는 authenticate(), login(), verify() 등 다양한 네이밍 사용
