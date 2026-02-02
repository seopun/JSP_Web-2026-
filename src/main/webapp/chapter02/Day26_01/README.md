코드 리뷰

파일: 01_memberjoin.jsp, MemberDTO.class, memberJoinProc.jsp, join.css
주제: JSP 액션 태그를 이용한 회원가입 폼 처리
날짜: 2026-01-26
핵심 개념

HTML 폼으로 받은 회원정보를 JSP 액션 태그(useBean, setProperty, getProperty)를 사용해 DTO 객체에 자동 매핑하고 출력하는 흐름입니다. 서블릿 없이 JSP만으로 데이터를 받아 처리하는 구조입니다.
주석 검토
1. "===== 멤버변수(필드) ====="

    판단: 정확

    설명: 구조 표시용 주석으로, 클래스 구성을 명확히 함

    관련 코드: MemberDTO 클래스

2. "<!-- MemberDTO mdto = new MemberDTO(); -->"

    판단: 보완 필요

    설명: useBean이 하는 일을 Java 코드로 표현한 것은 맞지만, 실제로는 "해당 id로 객체가 이미 있으면 재사용, 없으면 생성"하는 로직입니다. 단순 new와 달리 scope(page/request/session/application) 내에서 객체를 관리합니다. 여기서는 scope를 명시하지 않아 기본값인 page scope가 적용됩니다.

    관련 코드: <jsp:useBean> 태그

3. "<!-- mdto.id -->"

    판단: 보완 필요

    설명: getProperty가 접근하는 대상을 표시한 것으로 보이지만, 실제로는 mdto.getId() 메서드를 호출합니다. 필드에 직접 접근하는 게 아니라 getter를 통한 접근입니다. JavaBeans 규약에 따라 property="id"는 getId() 메서드와 자동 매핑됩니다.

    관련 코드: <jsp:getProperty>

주석 없는 핵심 구간

    request.setCharacterEncoding("utf-8"): 한글 깨짐 방지를 위해 요청 파라미터의 인코딩을 설정. POST 방식으로 전달된 데이터를 읽기 전에 반드시 호출해야 합니다.
    검색어: "JSP request character encoding 한글"

    property="*": 폼의 name 속성과 DTO의 필드명이 일치하면 모든 값을 자동으로 setter에 매핑. name="id"는 setId()로, name="email"은 setEmail()로 자동 연결됩니다.
    검색어: "JSP setProperty asterisk wildcard"

    getProperty vs 스크립틀릿: 마지막 address 출력에서 두 방식을 모두 사용했습니다. <jsp:getProperty>는 선언적 방식, <%=mdto.getAddress()%>는 스크립틀릿 방식으로 결과는 동일하지만 JSP 2.0 이후로는 EL(Expression Language) ${mdto.address}가 권장됩니다.
    검색어: "JSP getProperty vs EL expression"

용어 정리

    DTO (Data Transfer Object): 계층 간 데이터 전달용 객체. 비즈니스 로직 없이 getter/setter만 가짐
    └ 어원/맥락: Transfer(전달) 목적에 최적화된 단순 구조

    JavaBeans 규약: private 필드 + public getter/setter + 기본 생성자를 갖춘 클래스. JSP 액션 태그가 자동 매핑할 때 이 규약을 따름
    └ 어원/맥락: Java 컴포넌트 재사용 표준

    액션 태그: <jsp:...> 형태로 XML 스타일의 JSP 기능. 스크립틀릿 없이 Java 객체 조작 가능
    └ 어원/맥락: 스크립틀릿 남용 방지를 위해 도입
