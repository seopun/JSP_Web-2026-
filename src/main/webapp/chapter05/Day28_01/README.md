코드 리뷰

· 파일: 01_jstlExam.jsp · 주제: JSTL Core 태그 라이브러리 기초 · 날짜: 2026-01-28
핵심 개념

JSP에서 자바 코드를 대신해 제어문, 변수 처리 등을 수행하는 JSTL(JSP Standard Tag Library)의 기본 태그 활용법입니다. <c:set>, <c:if>, <c:choose>, <c:forEach>를 통해 로직을 구현합니다.
주석 검토

    "taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"가 상징하는 바가 뭐지?" · 판단: 질문/의문 · 설명: JSP 페이지에서 JSTL의 Core(핵심) 라이브러리를 사용하겠다고 선언하는 구문입니다. prefix="c"는 앞으로 이 라이브러리의 태그를 사용할 때 <c:태그명> 형태의 접두사를 붙이겠다는 약속입니다. · 관련 코드: <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

    "'user1'처럼 작은 따옴표나 큰 따옴표가 필요함." · 판단: 정확 · 설명: EL(Expression Language, ${}) 내에서 문자열 값을 나타낼 때는 따옴표로 감싸야 식별자와 구분됩니다. · 관련 코드: <c:if test="${ ifMsg == 'user1' }" var="result">

    "'c:otherwise'는 그 밖에. else 같은 건가. when이 조건? choose wise" · 판단: 정확 · 설명: 자바의 switch-case 또는 if-else if-else 구조와 같습니다. <c:when>은 if 또는 case에 해당하며, <c:otherwise>는 어떤 조건도 만족하지 않을 때 실행되는 else 또는 default 역할입니다. · 관련 코드: <c:choose>, <c:when>, <c:otherwise>

    "결국 이런 문법을 뭐라고 하는 거지? 쉽지 않네." · 판단: 질문/의문 · 설명: 이를 **JSTL(JSP Standard Tag Library)**이라고 부릅니다. 자바 코드를 HTML 태그 형태로 추상화하여 JSP의 가독성을 높이는 기술입니다. · 관련 코드: 전체 파일 내용

주석 없는 핵심 구간

· c:set / c:remove: 특정 스코프에 변수를 저장하거나 삭제하는 기능을 수행합니다. 검색어: "JSTL c:set c:remove"

· c:catch: 자바의 try-catch 문처럼 실행 중 발생한 예외를 잡아 지정한 변수에 저장합니다. 검색어: "JSTL c:catch exception handling"

· c:forEach: 주어진 범위(begin~end)나 컬렉션을 반복하며 내부 코드를 실행합니다. 검색어: "JSTL c:forEach loop"
명령어 요약 (암기용)

· c:set: JSP 내에서 사용될 변수를 선언하고 값을 할당 · 호출 형태: <c:set var="변수명" value="값" />

· c:if: test 속성 내의 조건식이 참일 때만 내부를 실행 · 호출 형태: <c:if test="${조건}">내용</c:if>

· c:choose: 다중 조건문(switch문과 유사)의 시작 · 호출 형태: <c:choose><c:when test="조건">...</c:when><c:otherwise>...</c:otherwise></c:choose>

· c:forEach: 지정된 범위만큼 반복 실행 · 호출 형태: <c:forEach var="변수" begin="시작" end="끝">...</c:forEach>

참고: 사용 맥락 JSTL은 JSP 내에서 자바 코드(<% ... %>)를 직접 작성하는 것을 방지하여 디자인과 로직의 혼재를 최소화하기 위해 사용합니다.